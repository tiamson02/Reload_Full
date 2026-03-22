Pathfinder = {
  Paths = {}
}
Graph = {
  Verts = {},
  Edges = {}
}
GraphVertex = {
  Edges = {},
  PathSearchCost = 0,
  Predecessor = nil,
  NodeRef = nil
}
GraphEdge = {Tail = nil, Head = nil}

function GraphVertex:AddEdge(edge)
  table.insert(self.Edges, edge)
end

function Pathfinder:CreateEdge(tail, head, twoway)
  local new_edge = Clone(GraphEdge)
  new_edge.Tail = tail
  new_edge.Head = head
  tail:AddEdge(new_edge)
  if twoway then
    local new_edge = Clone(GraphEdge)
    new_edge.Tail = head
    new_edge.Head = tail
    head:AddEdge(new_edge)
  end
end

function Pathfinder:ReleasePath(set)
  Paths[set._Name] = nil
end

function Pathfinder:CreatePath(set)
  if not set then
    return
  end
  if not self.Paths[set._Name] then
    self.Paths[set._Name] = Clone(Graph)
  else
    return self.Paths[set._Name]
  end
  local graph = self.Paths[set._Name]
  local idx = 1
  for i, v in set.Nodes, nil do
    local vertex_obj = _G[v]
    if vertex_obj then
      local new_vert = Clone(GraphVertex)
      Clone(GraphVertex)
      new_vert.NodeRef = vertex_obj
      new_vert.NodeRef.__idx = idx
      table.insert(graph.Verts, new_vert)
    end
    idx = idx + 1
  end
  for i, v in graph.Verts, nil do
    local tail = v.NodeRef
    for j, k in tail.Connections, nil do
      local head = _G[k]
      self:CreateEdge(v, graph.Verts[head.__idx], false)
    end
  end
  return self.Paths[set._Name]
end

function Pathfinder:InsertToQueue(queue, val)
  table.insert(queue, val)
end

function Pathfinder:RemoveFromQueue(queue, val)
  for i, v in queue, nil do
    if v == val then
      table.remove(queue, i)
    end
  end
end

function Pathfinder:PopFromQueue(queue)
  local minimal = 9999
  local obj, idx
  for i, v in queue, nil do
    if minimal > v.PathSearchCost then
      obj = v
      idx = i
      minimal = v.PathSearchCost
    end
  end
  if obj then
    return obj
  end
end

function Pathfinder:InitSearch(path)
  for i, v in path.Verts, nil do
    v.PathSearchCost = 9999
    v.Predecessor = nil
  end
end

function Pathfinder:CalcEdgeCost(edge)
  local o1 = edge.Tail.NodeRef
  local o2 = edge.Head.NodeRef
  return Dist3D(o1.Pos.X, o1.Pos.Y, o1.Pos.Z, o2.Pos.X, o2.Pos.Y, o2.Pos.Z)
end

function Pathfinder:Test(path)
  if not path then
    return
  end
  local pathobj = self:CreatePath(path)
  if not pathobj then
    return
  end
  local src = pathobj.Verts[1]
  local dst = pathobj.Verts[4]
  self:CalculateShorthestPath(pathobj, src, dst)
end

function Pathfinder:GetNextPoint(actor)
  local point = actor._calculatedPath[actor._currentPathPoint]
  actor._currentPathPoint = actor._currentPathPoint - 1
  return point.Pos.X, point.Pos.Y, point.Pos.Z
end

function Pathfinder:IsPathFinnished(actor)
  return actor._currentPathPoint and actor._currentPathPoint < 1
end

function Pathfinder:CalculatePath(path, actor, srcx, srcy, srcz, dstx, dsty, dstz)
  local n1 = 9999
  local nodeSrc
  local n2 = 9999
  local nodeDst
  for i, v in path.Verts, nil do
    local pos = v.NodeRef.Pos
    local d1 = Dist3D(srcx, srcy, srcz, pos.X, pos.Y, pos.Z)
    if n1 > d1 then
      n1 = d1
      nodeSrc = v
    end
    local d2 = Dist3D(dstx, dsty, dstz, pos.X, pos.Y, pos.Z)
    if n2 > d2 then
      n2 = d2
      nodeDst = v
    end
  end
  if nodeSrc and nodeDst and Pathfinder:CalculateShorthestPath(path, nodeSrc, nodeDst, actor) then
    return true
  else
    return
  end
end

function Pathfinder:CalculateShorthestPath(path, from, to, actor)
  self:InitSearch(path)
  if from == to then
    actor._calculatedPath = {}
    table.insert(actor._calculatedPath, from.NodeRef)
    actor._currentPathPoint = 1
    return true
  end
  local fringe = {}
  from.PathSearchCost = 0
  self:InsertToQueue(fringe, from)
  local currVertex = from
  local total_cost = 9999
  while 0 < table.getn(fringe) do
    local edges = currVertex.Edges
    for i, v in edges, nil do
      local neightbour = v.Head
      if neightbour ~= currVertex then
        local edgeCost = self:CalcEdgeCost(v)
        local newCostToThisVert = currVertex.PathSearchCost + edgeCost
        local currentCostToThisVert = neightbour.PathSearchCost
        if newCostToThisVert < currentCostToThisVert and total_cost > newCostToThisVert then
          neightbour.PathSearchCost = newCostToThisVert
          neightbour.Predecessor = currVertex
          if neightbour == to then
            total_cost = newCostToThisVert
          end
          self:InsertToQueue(fringe, neightbour)
        end
      end
    end
    self:RemoveFromQueue(fringe, currVertex)
    if 0 < table.getn(fringe) then
      currVertex = self:PopFromQueue(fringe)
    end
  end
  if total_cost < 9999 then
    actor._calculatedPath = {}
    local vert = to
    repeat
      table.insert(actor._calculatedPath, vert.NodeRef)
      vert = vert.Predecessor
    until vert == from
    table.insert(actor._calculatedPath, from.NodeRef)
    actor._currentPathPoint = table.getn(actor._calculatedPath)
    local str = "Path found: "
    for i, v in actor._calculatedPath, nil do
      str = str .. v._Name .. "-> "
    end
    return true
  else
    return
  end
end
