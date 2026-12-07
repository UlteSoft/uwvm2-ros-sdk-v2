import core.stdc.stdio : puts;

int main()
{
    auto values = new int[24];
    foreach (index, ref value; values)
        value = cast(int)index + 1;
    int sum;
    foreach (value; values)
        sum += value;
    if (sum != 300)
        return 2;
    puts("D sequence: 300");
    return 0;
}
