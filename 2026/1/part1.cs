string inputStr = File.ReadAllText("input.txt");
string[] input = inputStr.Split(["\n"], StringSplitOptions.RemoveEmptyEntries);

Dictionary<string, int> counts = new Dictionary<string, int>();

foreach (var s in input)
{
	counts[s] = counts.GetValueOrDefault(s) + 1;
}

var topN = counts.OrderBy(kvp => -kvp.Value).Take(3);

var ans = 1;
foreach (var n in topN)
{
	ans *= int.Parse(n.Key);
}

Console.WriteLine(ans);
