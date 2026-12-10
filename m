Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAC2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCN5QAsj;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IJ1V974P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5qvZyiOxi6q6Hb89vWM0HI8QVF39xGvm4YehbCvdvio=; b=RCN5QAsjiU9APz
	VFeQaW9khl6Si1XStRGF8PT8wfk8AFUQdqD+xO0zxnp5qjadH70No6JE3PqOXB+Vpat2wZKoZlj6U
	NnfRtPmdM8QFjifHJFSXKh6/el1tDm1Mj4H8wX3RZ7JjuyBba7z6FDx7TfNqJXwq3aAU3gxS+4MaR
	jnxav/kzmPhACeZ+kA3dTqM1w5Ux0KAWGIdr/iK4VeNU64zxZqMIdDaWfEyOPXRyz1iGEVrehEfEL
	jJ1xHmk1AcSFhHBncYrZK1rmWB9r7SNBb9JsmqLEibWr6S3dDe/GvtfJNKKrpePExdfKRrTe//F65
	7a5gT5ncghlztZmImM+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbglJ-0000000Fuky-3LJT;
	Thu, 10 Dec 2026 16:12:53 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbglG-0000000Fujv-478D
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:12:52 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 970661476;
	Thu, 10 Dec 2026 08:12:46 -0800 (PST)
Received: from [10.57.54.4] (unknown [10.57.54.4])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9C7673F632;
	Thu, 10 Dec 2026 08:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796919169; bh=GwPq9oYVI+mrM0jrDckJ5KWh0pnCkLzo70mBpazrIOI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IJ1V974PZzQXVRh6tiTebuWL9+5DECV7aB5Z3Ic+5rpt+0nr3IhXM1RUaSSlh6480
	 CCk0O5LVOv5IASoOOGkkgkqOhM6t+BDG5gAI+WFbfUyIWEm2av6VEZU8X112G+cIIu
	 iBuewJnnpu3buj55UVAk3DbJYLnz4KdBGE65Nyo4=
Message-ID: <15fbf9a0-b6ca-46f8-aabb-49bd06494244@arm.com>
Date: Thu, 10 Dec 2026 16:12:43 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
To: Sven Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Hendrik Brueckner <brueckner@linux.ibm.com>,
 Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>,
 linux-s390@vger.kernel.org
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-4-svens@linux.ibm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261210144240.351272-4-svens@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_081251_119668_24EBF972 
X-CRM114-Status: GOOD (  33.15  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 2:42 pm, Sven Schnelle wrote:
> s390 support for ARM guests supports hardware acceleration for
> crypto and other functions. This is implemented by providing a special
> memory region than can be accessed via st64bv0. To allow userspace to
> utilize this functionality, add a driver to map the accelerator memory
> region into the userspace process. Note that the misc device files
> are created with permission 0666 so all userspace processes can use
> the driver without additional configuration.
> 
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> ---
>   MAINTAINERS                       |   1 +
>   drivers/firmware/Kconfig          |  11 ++
>   drivers/firmware/Makefile         |   1 +
>   drivers/firmware/platform-accel.c | 204 ++++++++++++++++++++++++++++++
>   4 files changed, 217 insertions(+)
>   create mode 100644 drivers/firmware/platform-accel.c
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 8ada9098c7c0..8afbb30902d5 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24905,6 +24905,7 @@ M:	Sven Schnelle <svens@linux.ibm.com>
>   L:	linux-s390@vger.kernel.org
>   S:	Supported
>   F:	Documentation/devicetree/bindings/firmware/ibm,arm64-accel.yaml
> +F:	drivers/firmware/platform-accel.c
>   
>   SAA6588 RDS RECEIVER DRIVER
>   M:	Hans Verkuil <hverkuil@kernel.org>
> diff --git a/drivers/firmware/Kconfig b/drivers/firmware/Kconfig
> index 43e2e2a64594..e5cfa4325720 100644
> --- a/drivers/firmware/Kconfig
> +++ b/drivers/firmware/Kconfig
> @@ -299,6 +299,17 @@ config TURRIS_MOX_RWTM_KEYCTL
>   
>   endif # TURRIS_MOX_RWTM
>   
> +config PLATFORM_ACCEL
> +	tristate "Acceleration driver for arm64"

Consider this in isolation from the point of view of the vast majority 
who will never have seen the context of this patch series - "for arm64" 
is meaningless for an option that is already dependent on ARM64, so the 
total actionable information presented to a user configuring a new 
kernel for whatever Arm-based system they have is "Acceleration driver"...

Also throughout, "platform" is an terribly confusing way to spell "s390 
KVM" given that this has absolutely nothing to do with the generic 
platform bus infrastructure that that prefix implies (other than being a 
consumer of it, but prefixing driver names with their bus type is not a 
thing, and even if it was then "accel" would hardly be a reasonable 
driver name either.)

As far as the rest of the driver goes, the lack of any kind of 
synchronisation is rather disconcerting. What prevents TTBR0_EL1 going 
out-of-context while the accelerator is... accelerating? Certainly not 
SVA, that's for sure.

Or if the whole thing is just a ruse and stores to the magic region 
actually just trap to "EL2" to do everything behind the VM's back, then 
I'd be inclined to think it would make more sense as some sort of virtio 
device or explicit SCMI-over-HVC firmware service, rather than an MMIO 
emulation.

Thanks,
Robin.

> +	depends on ARM64 || COMPILE_TEST
> +	depends on IOMMU_SUPPORT
> +	select IOMMU_SVA
> +	help
> +	  Say y here to enable the platform driver for providing a userspace
> +	  device to utilize acceleration in s390 ARM KVM guests. This works by
> +	  providing a misc device which can be used to mmap() the required
> +	  memory region and perform functions with st64bv0 on it.
> +
>   source "drivers/firmware/arm_ffa/Kconfig"
>   source "drivers/firmware/arm_rmm/Kconfig"
>   source "drivers/firmware/broadcom/Kconfig"
> diff --git a/drivers/firmware/Makefile b/drivers/firmware/Makefile
> index 50b338313152..c76e84872fc1 100644
> --- a/drivers/firmware/Makefile
> +++ b/drivers/firmware/Makefile
> @@ -24,6 +24,7 @@ obj-$(CONFIG_TH1520_AON_PROTOCOL) += thead,th1520-aon.o
>   obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
>   obj-$(CONFIG_TRUSTED_FOUNDATIONS) += trusted_foundations.o
>   obj-$(CONFIG_TURRIS_MOX_RWTM)	+= turris-mox-rwtm.o
> +obj-$(CONFIG_PLATFORM_ACCEL)	+= platform-accel.o
>   
>   obj-y				+= arm_ffa/
>   obj-y				+= arm_rmm/
> diff --git a/drivers/firmware/platform-accel.c b/drivers/firmware/platform-accel.c
> new file mode 100644
> index 000000000000..a7a8983cd4d3
> --- /dev/null
> +++ b/drivers/firmware/platform-accel.c
> @@ -0,0 +1,204 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/acpi.h>
> +#include <linux/io.h>
> +#include <linux/mm.h>
> +#include <linux/miscdevice.h>
> +#include <linux/iommu.h>
> +#include <linux/cpufeature.h>
> +#include <linux/pgtable.h>
> +
> +struct platform_accel {
> +	struct platform_device *pdev;
> +	resource_size_t phys_size;
> +	phys_addr_t phys_base;
> +	struct miscdevice misc;
> +	struct mutex lock;
> +	struct list_head files;
> +	bool present;
> +};
> +
> +struct platform_accel_file {
> +	struct address_space *mapping;
> +	struct platform_accel *dev;
> +	struct list_head list;
> +};
> +
> +static int platform_accel_open(struct inode *inode, struct file *filep)
> +{
> +	struct miscdevice *misc = filep->private_data;
> +	struct platform_accel *dev = container_of(misc, struct platform_accel, misc);
> +	struct platform_accel_file *priv;
> +	int ret;
> +
> +	priv = kzalloc_obj(struct platform_accel_file);
> +	if (!priv)
> +		return -ENOMEM;
> +	guard(mutex)(&dev->lock);
> +	if (!dev->present) {
> +		ret = -ENODEV;
> +		goto err_free;
> +	}
> +	ret = iommu_sva_bind_device_no_iommu(&dev->pdev->dev, current->mm);
> +	if (ret)
> +		goto err_free;
> +	priv->dev = dev;
> +	priv->mapping = filep->f_mapping;
> +	list_add(&priv->list, &dev->files);
> +	filep->private_data = priv;
> +	return nonseekable_open(inode, filep);
> +err_free:
> +	kfree(priv);
> +	return ret;
> +}
> +
> +static int platform_accel_release(struct inode *inode, struct file *filep)
> +{
> +	struct platform_accel_file *priv = filep->private_data;
> +
> +	guard(mutex)(&priv->dev->lock);
> +	list_del(&priv->list);
> +	kfree(priv);
> +	return 0;
> +}
> +
> +static int platform_accel_mmap_prepare(struct vm_area_desc *desc)
> +{
> +	struct platform_accel_file *priv = desc->file->private_data;
> +	struct platform_accel *dev = priv->dev;
> +
> +	guard(mutex)(&dev->lock);
> +	if (!dev->present)
> +		return -ENODEV;
> +	if (!vma_desc_test(desc, VMA_SHARED_BIT))
> +		return -EINVAL;
> +	desc->page_prot = pgprot_device(desc->page_prot);
> +	vma_desc_set_flags(desc, VMA_DONTCOPY_BIT, VMA_DONTDUMP_BIT);
> +	mmap_action_simple_ioremap(desc, dev->phys_base, dev->phys_size);
> +	return 0;
> +}
> +
> +static const struct file_operations platform_accel_fops = {
> +	.owner = THIS_MODULE,
> +	.open = platform_accel_open,
> +	.release = platform_accel_release,
> +	.mmap_prepare = platform_accel_mmap_prepare,
> +};
> +
> +static struct platform_accel platform_accel_dev_cpacf = {
> +	.misc = {
> +		.name = "platform-accel-cpacf",
> +		.minor = MISC_DYNAMIC_MINOR,
> +		.fops = &platform_accel_fops,
> +		.mode = 0666,
> +	},
> +	.lock = __MUTEX_INITIALIZER(platform_accel_dev_cpacf.lock),
> +	.files = LIST_HEAD_INIT(platform_accel_dev_cpacf.files),
> +};
> +
> +static struct platform_accel platform_accel_dev_dfltcc = {
> +	.misc = {
> +		.name = "platform-accel-dfltcc",
> +		.minor = MISC_DYNAMIC_MINOR,
> +		.fops = &platform_accel_fops,
> +		.mode = 0666,
> +	},
> +	.lock = __MUTEX_INITIALIZER(platform_accel_dev_dfltcc.lock),
> +	.files = LIST_HEAD_INIT(platform_accel_dev_dfltcc.files),
> +};
> +
> +static int platform_accel_do_platform_probe(struct platform_device *pdev)
> +{
> +	struct platform_accel *dev = platform_get_drvdata(pdev);
> +	struct resource *res;
> +
> +	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
> +	if (!res)
> +		return -ENODEV;
> +	if (!IS_ALIGNED(res->start, PAGE_SIZE))
> +		return -EINVAL;
> +	if (!IS_ALIGNED(resource_size(res), PAGE_SIZE))
> +		return -EINVAL;
> +	if (!devm_request_mem_region(&pdev->dev, res->start, resource_size(res), KBUILD_MODNAME))
> +		return -EBUSY;
> +	dev->phys_base = res->start;
> +	dev->phys_size = resource_size(res);
> +	dev->pdev = pdev;
> +	return 0;
> +}
> +
> +static int platform_accel_probe(struct platform_device *pdev)
> +{
> +	struct platform_accel *dev;
> +	int err;
> +
> +	dev = (struct platform_accel *)device_get_match_data(&pdev->dev);
> +	if (!dev)
> +		return -EINVAL;
> +	scoped_guard(mutex, &dev->lock) {
> +		if (dev->present)
> +			return -EBUSY;
> +		platform_set_drvdata(pdev, dev);
> +		err = platform_accel_do_platform_probe(pdev);
> +		if (err) {
> +			platform_set_drvdata(pdev, NULL);
> +			return err;
> +		}
> +		dev->present = true;
> +	}
> +	err = misc_register(&dev->misc);
> +	if (!err)
> +		return 0;
> +	scoped_guard(mutex, &dev->lock) {
> +		dev->present = false;
> +		dev->pdev = NULL;
> +	}
> +	platform_set_drvdata(pdev, NULL);
> +	return err;
> +}
> +
> +static void platform_accel_remove(struct platform_device *pdev)
> +{
> +	struct platform_accel *dev = platform_get_drvdata(pdev);
> +	struct platform_accel_file *priv, *tmp;
> +
> +	scoped_guard(mutex, &dev->lock)
> +		dev->present = false;
> +	misc_deregister(&dev->misc);
> +	scoped_guard(mutex, &dev->lock) {
> +		list_for_each_entry_safe(priv, tmp, &dev->files, list)
> +			unmap_mapping_range(priv->mapping, 0, 0, 1);
> +		platform_set_drvdata(pdev, NULL);
> +		dev->pdev = NULL;
> +	}
> +}
> +
> +static const struct of_device_id platform_accel_of_match[] = {
> +	{ .compatible = "ibm,platform-accel-v1.0-cpacf", .data = &platform_accel_dev_cpacf },
> +	{ .compatible = "ibm,platform-accel-v1.0-dfltcc", .data = &platform_accel_dev_dfltcc },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, platform_accel_of_match);
> +
> +static const struct acpi_device_id platform_accel_acpi_match[] = {
> +	{ .id = "IBM077A", .driver_data = (kernel_ulong_t)&platform_accel_dev_cpacf },
> +	{ .id = "IBM077B", .driver_data = (kernel_ulong_t)&platform_accel_dev_dfltcc },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
> +
> +static struct platform_driver platform_accel_driver = {
> +	.probe = platform_accel_probe,
> +	.remove = platform_accel_remove,
> +	.driver = {
> +		.name = "platform-accel",
> +		.of_match_table = platform_accel_of_match,
> +		.acpi_match_table = platform_accel_acpi_match,
> +	}
> +};
> +module_platform_driver(platform_accel_driver);
> +
> +MODULE_AUTHOR("IBM Corporation");
> +MODULE_DESCRIPTION("IBM s390 ARM acceleration platform driver");
> +MODULE_LICENSE("GPL");


