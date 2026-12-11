Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE544606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VeVQvItJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tg5sXtt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bD3YxgIY2J+izlsvbXTL0LsFcNbxG1RLuG9fgqQHSlM=; b=VeVQvItJHL/rm1bMpeFa3QSuZN
	wGk2JAzdKNTyoYeyOCNVRcg36TU6d/JjOV+CLfUttw9jlUh2sds3OtJMGc6SQbjcxq1Urr8R79wTp
	8sH9hyuDD9MgbpikxcqMDE9h1j99Zi7aCGY/kXugsWK6KReIPlsLQt9pCDDOUXTXUkJc9qrk7u3SA
	enqgtGeSrPNiOyGcsn/PZ4D2snSAec5fMwIlGbuyKgb/Yt2hOT8ONYvJ36GsnhbW8RNhdLd3jRQGz
	EITrA/K/kDmMkOr76xlFIUt3PBFjk595Kwa4aTQ/hCLFzIX95EK211pcIRFUaTZeTIfbgjUlawIfx
	Yd7XN8lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuxy-0000000HX0U-3mhn;
	Fri, 11 Dec 2026 07:22:54 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuxv-0000000HWzD-0cmC
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:22:53 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 587C22F;
	Thu, 10 Dec 2026 23:22:45 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6167C3F7B4;
	Thu, 10 Dec 2026 23:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796973768; bh=fTbCDusHK20qIMemhZJqnpbxfj5AOjtRtMwZHZDpC04=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tg5sXtt87SC5ygPPQTdmKFdzVZlfrdpkdJrOz6i8d39xx0L5Tqhg8IqR1dNZUfJ/s
	 qlegyetOYDT87kZX0FrVjpFFqk0pOTYZKTyFa61ss1fGUHn05gVH+VsUT1Y58bF26c
	 Y+vHTQobzRFG4Qu2yZBAS8Y1jJTJ+EeEtHSy0KpY=
Date: Fri, 11 Dec 2026 07:22:37 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
	ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
	fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
	aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <axukvarSscd5h178@pluto>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
 <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_232251_456644_2334E65C 
X-CRM114-Status: GOOD (  39.44  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:34:18PM +0800, Huang Yiwei wrote:
> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.

Hi,

> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: James Morse <james.morse@arm.com>
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
> Huang Yiwei: reworked to provide typed msc_read() and msc_write()
> operations that build the MPAM-Fb payload in the protocol, instead of a
> generic message transfer operation.

Beside the doubt about the SoB chain that Jonathan already pointed out,
can you please annotate (in a shorter form) this change of yours above
in the commit message as usually done like:

Signed-off-by: James Morse <james.morse@arm.com>
[Huang: reworked to...]
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>

...so that this rework is tracked in the commit message

> 
>  drivers/firmware/arm_scmi/Makefile    |   2 +-
>  drivers/firmware/arm_scmi/driver.c    |   2 +
>  drivers/firmware/arm_scmi/mpam.c      | 157 ++++++++++++++++++++++++++
>  drivers/firmware/arm_scmi/protocols.h |   1 +
>  include/linux/scmi_protocol.h         |  16 +++
>  5 files changed, 177 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/firmware/arm_scmi/mpam.c
> 
> diff --git a/drivers/firmware/arm_scmi/Makefile b/drivers/firmware/arm_scmi/Makefile
> index 780cd62b2f78..caa61f16d12f 100644
> --- a/drivers/firmware/arm_scmi/Makefile
> +++ b/drivers/firmware/arm_scmi/Makefile
> @@ -8,7 +8,7 @@ scmi-driver-$(CONFIG_ARM_SCMI_RAW_MODE_SUPPORT) += raw_mode.o
>  scmi-transport-$(CONFIG_ARM_SCMI_HAVE_SHMEM) = shmem.o
>  scmi-transport-$(CONFIG_ARM_SCMI_HAVE_MSG) += msg.o
>  scmi-protocols-y := base.o clock.o perf.o power.o reset.o sensors.o system.o voltage.o powercap.o
> -scmi-protocols-y += pinctrl.o
> +scmi-protocols-y += pinctrl.o mpam.o
>  scmi-module-objs := $(scmi-driver-y) $(scmi-protocols-y) $(scmi-transport-y)
>  
>  obj-$(CONFIG_ARM_SCMI_PROTOCOL) += transports/
> diff --git a/drivers/firmware/arm_scmi/driver.c b/drivers/firmware/arm_scmi/driver.c
> index b753a02f1358..490f68926ae3 100644
> --- a/drivers/firmware/arm_scmi/driver.c
> +++ b/drivers/firmware/arm_scmi/driver.c
> @@ -3629,6 +3629,7 @@ static int __init scmi_driver_init(void)
>  	scmi_system_register();
>  	scmi_powercap_register();
>  	scmi_pinctrl_register();
> +	scmi_mpam_register();
>  
>  	return platform_driver_register(&scmi_driver);
>  }
> @@ -3647,6 +3648,7 @@ static void __exit scmi_driver_exit(void)
>  	scmi_system_unregister();
>  	scmi_powercap_unregister();
>  	scmi_pinctrl_unregister();
> +	scmi_mpam_unregister();
>  
>  	platform_driver_unregister(&scmi_driver);
>  
> diff --git a/drivers/firmware/arm_scmi/mpam.c b/drivers/firmware/arm_scmi/mpam.c
> new file mode 100644
> index 000000000000..16e357478ad5
> --- /dev/null
> +++ b/drivers/firmware/arm_scmi/mpam.c

This needs to be rebased on latest sudeep/for-next/arm_fw/updates
since the whole firmware directories layout has been reworked to
drivers/firmware/arm/scmi/

> @@ -0,0 +1,157 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * System Control and Management Interface (SCMI) MPAM Protocol
> + *
> + * Copyright (C) 2024 ARM Ltd.
> + */
> +
> +#include <linux/module.h>
> +#include <linux/scmi_protocol.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +
> +#include "protocols.h"
> +
> +#define SCMI_PROTOCOL_SUPPORTED_VERSION		0x10000
> +
> +enum scmi_mpam_protocol_cmd {
> +	MPAM_MSC_READ = 0x4,
> +	MPAM_MSC_WRITE = 0x5,
> +};
> +
> +struct scmi_msg_mpam_msc_read {
> +	__le32 msc_id;
> +	__le32 flags;
> +	__le32 reg;
> +};
> +
> +struct scmi_msg_mpam_msc_write {
> +	__le32 msc_id;
> +	__le32 flags;
> +	__le32 reg;
> +	__le32 value;
> +};
> +
> +static int scmi_mpam_msc_read(const struct scmi_protocol_handle *ph,
> +			      u32 msc_id, u32 reg, u32 *value)
> +{
> +	struct scmi_msg_mpam_msc_read *msg;
> +	struct scmi_xfer *t;
> +	int ret;
> +
> +	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_READ, sizeof(*msg),
> +				      sizeof(__le32), &t);
> +	if (ret)
> +		return ret;
> +
> +	msg = t->tx.buf;
> +	*msg = (struct scmi_msg_mpam_msc_read) {
> +		.msc_id = cpu_to_le32(msc_id),
> +		.flags = 0,
> +		.reg = cpu_to_le32(reg),
> +	};
> +
> +	ret = ph->xops->do_xfer(ph, t);
> +	if (ret)
> +		goto put_xfer;

I know that Kernel style prefers bailing out on failure immediately like
this, BUT the whole SCMI stack around these command-exchanges is
currently instead laid out as:

	ret = ph->xops->do_xfer(ph, t);
	if (!ret) {
		///process successful reply
	}
	
	ph->xops->xfer_put(ph, t);

So I would keep this style for consistency.
	
> +
> +	if (t->rx.len < sizeof(__le32)) {
> +		ret = -EPROTO;
> +		goto put_xfer;
> +	}

This is NOT needed anymore since

	b7c4069735cb firmware: arm: scmi: Additional iterators consistency checks

which is queued in the above Sudeep branch

> +
> +	*value = get_unaligned_le32(t->rx.buf);
> +
> +put_xfer:
> +	ph->xops->xfer_put(ph, t);
> +
> +	return ret;
> +}
> +
> +static int scmi_mpam_msc_write(const struct scmi_protocol_handle *ph,
> +			       u32 msc_id, u32 reg, u32 value)
> +{
> +	struct scmi_msg_mpam_msc_write *msg;
> +	struct scmi_xfer *t;
> +	int ret;
> +
> +	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_WRITE, sizeof(*msg), 0, &t);
> +	if (ret)
> +		return ret;
> +
> +	msg = t->tx.buf;
> +	*msg = (struct scmi_msg_mpam_msc_write) {
> +		.msc_id = cpu_to_le32(msc_id),
> +		.flags = 0,
> +		.reg = cpu_to_le32(reg),
> +		.value = cpu_to_le32(value),
> +	};
> +
> +	ret = ph->xops->do_xfer(ph, t);
> +
> +	ph->xops->xfer_put(ph, t);
> +
> +	return ret;
> +}
> +
> +static const struct scmi_mpam_proto_ops mpam_proto_ops = {
> +	.msc_read = scmi_mpam_msc_read,
> +	.msc_write = scmi_mpam_msc_write,
> +};
> +
> +static int scmi_mpam_protocol_init(const struct scmi_protocol_handle *ph)
> +{
> +	struct scmi_xfer *t;
> +	u32 version;
> +	int ret;
> +
> +	/*
> +	 * The core falls back to the version supported by this driver when it
> +	 * can't negotiate a version with a platform advertising a newer one,
> +	 * and ph->version then hides the advertised version. Backward
> +	 * compatibility is not assured, so check the version advertised by the
> +	 * platform instead.

This is an interesting corner case not supported by the current protocol
versioning support in the core, I would say that in order to solve this
in a generic way without querying again here, we could expose the pi->version
advertised by the platform in some new field like ph->platform_version (?)
and use that handle this

> +	 */
> +	ret = ph->xops->xfer_get_init(ph, PROTOCOL_VERSION, 0, sizeof(__le32), &t);
> +	if (ret)
> +		return ret;
> +
> +	ret = ph->xops->do_xfer(ph, t);
> +	if (ret)
> +		goto put_xfer;
> +

Ditto. (but you could skip all of this with ph->platform_version)

> +	if (t->rx.len < sizeof(__le32)) {
> +		ret = -EPROTO;
> +		goto put_xfer;
> +	}
> +

Ditto. (but you could skip all of this with ph->platform_version)

> +	version = get_unaligned_le32(t->rx.buf);
> +
> +put_xfer:
> +	ph->xops->xfer_put(ph, t);
> +	if (ret)
> +		return ret;
> +
> +	dev_dbg(ph->dev, "MPAM Version %d.%d\n",
> +		PROTOCOL_REV_MAJOR(version), PROTOCOL_REV_MINOR(version));
> +
> +	/* The message layout is only defined for version 1.x */
> +	if (PROTOCOL_REV_MAJOR(version) != 1) {
> +		dev_err(ph->dev, "Unsupported MPAM protocol version %d.%d\n",
> +			PROTOCOL_REV_MAJOR(version),
> +			PROTOCOL_REV_MINOR(version));
> +		return -EOPNOTSUPP;
> +	}

Also, I could be wrong because I have no clear recollection now of the spec,
BUT version 1 is the initial one I think, have we already dropped this support
in a following spec ? Is there a new version released of MPAM-fb at all ?

Thanks,
Cristian

