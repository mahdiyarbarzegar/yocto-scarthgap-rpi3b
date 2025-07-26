#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/i2c.h>
#include <linux/of_device.h>

static int sht31_probe(struct i2c_client *client) {
    dev_info(&client->dev, "The custom sht31 sensor device probed\n");
    return 0;
}

static void sht31_remove(struct i2c_client *client) {
    dev_info(&client->dev, "The custom sht31 sensor device removed\n");
}

static const struct of_device_id sht31_custom_dt_ids[] = {
    {.compatible = "rpilinux,sht31-custom" },
    {}
};
MODULE_DEVICE_TABLE(of, sht31_custom_dt_ids);

static struct i2c_driver sht31_custom_driver = {
    .driver = {
        .name = "sht31_custom_driver",
        .of_match_table = sht31_custom_dt_ids,
    },
    .probe = sht31_probe,
    .remove = sht31_remove,
};

module_i2c_driver(sht31_custom_driver);

MODULE_AUTHOR("Mahdiyar Barzegar");
MODULE_DESCRIPTION("My Custom SHT31 Sensor Driver");
MODULE_LICENSE("GPL");