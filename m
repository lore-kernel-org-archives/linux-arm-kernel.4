Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC182606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b7Dc6O1i;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=aH6rxSav
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XsSSJhVyrjKd614SLOhnCI7oJx9ijY1BJPI4GEqZ9+M=; b=b7Dc6O1itAKP8fxZULkgFVfAOL
	lOvUdK0fF1QgoguKoLjPGtPG0HjXiF94Xr8Ztpivbo5GeQ24yqhm/CnAu07sRJ7pI3dYTQgex8TdT
	wuctbKtl9eQd9sm/vN0nNG/qN3Gzy38INyDcs/Nlf7x/6yrRXuP/KBsPfBhPdvmuk6nipTWEtrLST
	eg/n0IgdS1M4MgRtAT4LV8rALBg/nPPxTtv4Y0EUGlmut8Mcz3Lkpi+3QXMrRfyA8DC8BWorO8JHl
	xXQnvOS6iNWEVL7RD0KJZispH7tcLNewyJjpGyF4ck4BINNWJ1geBityd33ImddlQ7shdO6lvKwQq
	By9YQ3mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBe-0000000HGyV-1yY2;
	Fri, 04 Dec 2026 09:02:38 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPBY-0000000HGsU-1Gn6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:02:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CD33B4E41881;
	Fri,  4 Dec 2026 09:02:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A1BA8603C4;
	Fri,  4 Dec 2026 09:02:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3177611EA0883;
	Fri, 04 Dec 2026 10:02:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796374948; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=XsSSJhVyrjKd614SLOhnCI7oJx9ijY1BJPI4GEqZ9+M=;
	b=aH6rxSavvbU5jpL8hNw9GVH5DeBNqFwuXZwUHJowh8Tthntdfygfl8DvxP5472UxeYQURM
	TG4jfHKAjqjbMyaluMrtPInK1F0KnYdtV1479HpfdQVD+ZdlZfOFbeWt6KWR+iZCwjWPrg
	h7yVro3hE0SKLuPHJc0hJD3qhWn1uaOpPjt8+hzl+Z6f2OsNvk88hs+l+rwQoJXkGrXOlL
	F+KZH4vdqSPk4V8DVcKv/WC0gbe2ya16m5pI+8Da1/+2PRfTyuH66JA2qFI5KyvmrtbfPm
	MgZWanVtgvxcuZO8K2ABfuQyxtkxIa4CNKM33Oc1M9GmC00/8ByxhUnrK5gR1Q==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>
Cc: linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	acpica-devel@lists.linux.dev,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v9 1/2] ACPI: Add basic support for ACPI 6.5 fixed clock resources
Date: Fri,  4 Dec 2026 10:02:09 +0100
Message-ID: <20261204090210.8950-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_010232_891971_0D6BCDF9 
X-CRM114-Status: GOOD (  34.77  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ACPI 6.5 introduced a clock input resource descriptor, which allows to
specify in the ACPI tables what clocks are connected to a given device.

This patch adds support for the most basic clock resource, which is the
one that represents a fixed clock without any external provider.
The new code will then create a clk_hw for each fixed clock resource,
which is then made available to the device drivers, that can obtain it
through a regular call to clk_get(NULL) for the first clock, or
clk_get("acpi-clkX") for the other ones (where X starts at 1 for the 2nd
clock).

Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

v9:
- Ignore fixed clocks referencing an external provider
- Ignore clocks whose rate overflow a 'unsigned long'
- Remove clocks before the call to acpi_device_cleanup()
- Move function prototypes to drivers/acpi/internal.h
- Init clk_list in acpi_init_device_object()
- Serialize acpi_dev_{init,remove}_clocks() with a mutex to avoid
  concurrent init/tear-down

v8: No change

v7:
- Prevent clocks from being added twice, by only calling
  acpi_dev_init_clocks() if the clock list is empty.

v6:
- Return -EFAULT instead of -EINVAL on bad firmware data
- Invert condition "res->type != ACPI_RESOURCE_TYPE_CLOCK_INPUT"
- Rename acpi_platform_init_clocks() to acpi_dev_init_clocks(), and move
  it to drivers/acpi/resource.c
- Make sure clock index is incremented even for non-fixed clocks
- Use non-devm variants of the clk/clkdev APIs
- Keep a list of the acpi_device's clk/clkdev data so that they can be
  unregistered on device removal
- acpi_dev_init_clocks() is now called from acpi_bus_attach()
- Add function acpi_dev_remove_clocks() to unregister the ACPI clocks,
  called on ACPI device removal
- Add documentation for these two functions
- Use acpi_handle_info() instead of dev_warn()

v5: Register fixed clock as "<ACPI_ID>-clkX" because we need a
    system-wide identifier there, and we don't have the 16-characters
    limit.
    Register the first clock to clkdev without a name, so that
    clk_get(NULL) will obtain it.
    Register every other clock for that ACPI device with a "acpi-clkX"
    name.

v4: Change clock names to "acpi-clkX", because ACPI devices names can be
    up to 17 characters long, and our clock name must be 16 characters
    max.

v3: No change

v2:
- Use the calculated clock name in devm_clk_hw_register_fixed_rate()
  instead of the device name
- Make sure clkres->scale is <= 2. The field is 2 bits but the value
  clkres->scale == 3 is not defined in the spec.
- Compute the fraction numerator using 64-bit math, to make sure it
  won't overflow on 32-bit systems.
- Initialize clocks only when the device_type matches
  ACPI_BUS_TYPE_DEVICE.
- Use a shorter name for clocks as the hard limit is 16 characters
  including the terminator.
---
 drivers/acpi/internal.h |   3 +
 drivers/acpi/resource.c | 147 ++++++++++++++++++++++++++++++++++++++++
 drivers/acpi/scan.c     |   7 ++
 include/acpi/acpi_bus.h |   1 +
 4 files changed, 158 insertions(+)

diff --git a/drivers/acpi/internal.h b/drivers/acpi/internal.h
index 472c383eaaec..106e640c3e04 100644
--- a/drivers/acpi/internal.h
+++ b/drivers/acpi/internal.h
@@ -129,6 +129,9 @@ bool acpi_device_is_first_physical_node(struct acpi_device *adev,
 					const struct device *dev);
 int acpi_bus_register_early_device(int type);
 
+int acpi_dev_init_clocks(struct acpi_device *adev);
+void acpi_dev_remove_clocks(struct acpi_device *adev);
+
 /* --------------------------------------------------------------------------
                      Device Matching and Notification
    -------------------------------------------------------------------------- */
diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
index 56df4599d360..587d9fa56e50 100644
--- a/drivers/acpi/resource.c
+++ b/drivers/acpi/resource.c
@@ -11,13 +11,34 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/clk-provider.h>
+#include <linux/clkdev.h>
 #include <linux/device.h>
 #include <linux/export.h>
 #include <linux/ioport.h>
+#include <linux/kconfig.h>
+#include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/irq.h>
 #include <linux/dmi.h>
 #include <linux/string_choices.h>
+#include <linux/units.h>
+
+#include "internal.h"
+
+struct acpi_clk_data {
+	struct acpi_device *adev;
+	unsigned int idx;
+};
+
+struct acpi_clk {
+	struct list_head list;
+	struct clk_lookup *lookup;
+	struct clk_hw *clk;
+};
+
+static DEFINE_MUTEX(acpi_clk_mutex);
 
 #ifdef CONFIG_X86
 #define valid_IRQ(i) (((i) != 0) && ((i) != 2))
@@ -1172,3 +1193,129 @@ struct acpi_device *acpi_resource_consumer(struct resource *res)
 	acpi_get_devices(NULL, acpi_res_consumer_cb, res, (void **) &consumer);
 	return consumer;
 }
+
+static int acpi_add_fixed_clock(struct acpi_resource *res, void *d)
+{
+	static const unsigned long clk_scale[] = { 1, HZ_PER_KHZ, HZ_PER_MHZ };
+	struct acpi_resource_clock_input *clkres;
+	struct acpi_clk_data *data = d;
+	struct acpi_device *adev = data->adev;
+	struct device *dev = &adev->dev;
+	struct clk_lookup *lookup;
+	const char *name = NULL;
+	struct acpi_clk *aclk;
+	struct clk_hw *clk;
+	unsigned int idx;
+	char buf[64];
+	u64 rate;
+
+	if (res->type != ACPI_RESOURCE_TYPE_CLOCK_INPUT)
+		return 1;
+
+	clkres = &res->data.clock_input;
+	idx = data->idx++;
+
+	if (clkres->mode || clkres->resource_source.string_length) {
+		acpi_handle_info(adev->handle, "Only fixed rate clocks supported for now.\n");
+		return 1; /* keep going */
+	}
+
+	if (clkres->frequency_divisor == 0 || clkres->scale > 2)
+		return -EFAULT;
+
+	rate = DIV_ROUND_UP_ULL((u64)clkres->frequency_numerator * clk_scale[clkres->scale],
+				clkres->frequency_divisor);
+	if (rate > ULONG_MAX) {
+		acpi_handle_info(adev->handle, "Fixed clock rate is too high.\n");
+		return 1; /* keep going */
+	}
+
+	/* When registering a clk_hw the name must be unique across all devs */
+	snprintf(buf, sizeof(buf), "%s-clk%u", dev_name(dev), idx);
+
+	clk = clk_hw_register_fixed_rate(dev, buf, NULL, 0, (unsigned long)rate);
+	if (IS_ERR(clk))
+		return PTR_ERR(clk);
+
+	if (idx > 0) {
+		/* When registering a clkdev the name must be <= 16 characters */
+		snprintf(buf, sizeof(buf), "acpi-clk%u", idx);
+		name = buf;
+	}
+
+	lookup = clkdev_hw_create(clk, name, "%s", dev_name(dev));
+	if (!lookup)
+		goto err_unregister_clk_hw;
+
+	aclk = kzalloc_obj(*aclk);
+	if (!aclk)
+		goto err_unregister_clkdev;
+
+	INIT_LIST_HEAD(&aclk->list);
+	aclk->lookup = lookup;
+	aclk->clk = clk;
+
+	list_add_tail(&aclk->list, &adev->clk_list);
+
+	return 1;
+
+err_unregister_clkdev:
+	clkdev_drop(lookup);
+err_unregister_clk_hw:
+	clk_hw_unregister_fixed_rate(clk);
+	return -ENOMEM;
+}
+
+/**
+ * acpi_dev_init_clocks - Register ACPI clocks of a device
+ * @adev: ACPI device node.
+ *
+ * This function will register the clock resources of the ACPI device against
+ * the common clock framework. The first clock can then be obtained with
+ * clk_get(NULL), every other clock can be obtained with clk_get("acpi-clkX")
+ * (where X starts at 1 for the 2nd clock).
+ *
+ * Returns a negative errno code on error, zero on success.
+ */
+int acpi_dev_init_clocks(struct acpi_device *adev)
+{
+	struct acpi_clk_data data = { .adev = adev };
+	LIST_HEAD(list);
+	int err = 0;
+
+	if (IS_ENABLED(CONFIG_COMMON_CLK)) {
+		guard(mutex)(&acpi_clk_mutex);
+
+		err = acpi_dev_get_resources(adev, &list, acpi_add_fixed_clock, &data);
+		if (err)
+			acpi_dev_remove_clocks(adev);
+	}
+
+	return err;
+}
+
+/**
+ * acpi_dev_remove_clocks - Unregister ACPI clocks of a device
+ * @adev: ACPI device node.
+ *
+ * This function will unregister any ACPI clock previously registered against
+ * the common clock framework by acpi_dev_init_clocks().
+ */
+void acpi_dev_remove_clocks(struct acpi_device *adev)
+{
+	struct list_head *list, *tmp;
+	struct acpi_clk *aclk;
+
+	if (IS_ENABLED(CONFIG_COMMON_CLK)) {
+		guard(mutex)(&acpi_clk_mutex);
+
+		list_for_each_safe(list, tmp, &adev->clk_list) {
+			aclk = container_of(list, struct acpi_clk, list);
+
+			list_del(&aclk->list);
+			clkdev_drop(aclk->lookup);
+			clk_hw_unregister_fixed_rate(aclk->clk);
+			kfree(aclk);
+		}
+	}
+}
diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 9218264f8da1..7b5695aca8be 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -649,6 +649,7 @@ static void acpi_device_del_work_fn(struct work_struct *work_not_used)
 		blocking_notifier_call_chain(&acpi_reconfig_chain,
 					     ACPI_RECONFIG_DEVICE_REMOVE, adev);
 
+		acpi_dev_remove_clocks(adev);
 		acpi_device_del(adev);
 		/*
 		 * Drop references to all power resources that might have been
@@ -1882,6 +1883,7 @@ void acpi_init_device_object(struct acpi_device *device, acpi_handle handle,
 	struct acpi_device *parent = acpi_find_parent_acpi_dev(handle);
 
 	INIT_LIST_HEAD(&device->pnp.ids);
+	INIT_LIST_HEAD(&device->clk_list);
 	device->device_type = type;
 	device->handle = handle;
 	device->dev.parent = parent ? &parent->dev : NULL;
@@ -2444,6 +2446,11 @@ static int acpi_bus_attach(struct acpi_device *device, void *first_pass)
 		return 0;
 	}
 
+	if (!device->flags.visited &&
+	    device->device_type == ACPI_BUS_TYPE_DEVICE &&
+	    list_empty(&device->clk_list))
+		acpi_dev_init_clocks(device);
+
 	if (device->handler)
 		goto ok;
 
diff --git a/include/acpi/acpi_bus.h b/include/acpi/acpi_bus.h
index fad52a96d613..5b0710057465 100644
--- a/include/acpi/acpi_bus.h
+++ b/include/acpi/acpi_bus.h
@@ -466,6 +466,7 @@ struct acpi_device {
 	struct list_head physical_node_list;
 	struct mutex physical_node_lock;
 	void (*remove)(struct acpi_device *);
+	struct list_head clk_list;
 };
 
 /* Non-device subnode */
-- 
2.47.3


