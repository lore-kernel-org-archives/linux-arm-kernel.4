Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213EB60A3829
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y7EyGAax
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:
	References:In-Reply-To:To:From:Subject:Content-Transfer-Encoding:Content-Type
	:MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4Qi2/00yTlcnVo+4wlImKa3uP462takW6DJC6XmRZ90=; b=Y7EyGAaxPxhSLG
	L34dsKdQrMtGqUVjU02ii2kTFHnvmceLPOJkZX1bTdvUyAiAqyesoreBQzYXBlHyEMN7RrRrxIqWA
	3jLjUw12b3o0p6KymvqXMWVcfO3nb7UnpfwhpseGuGd5IPsnIgJmDoGeiJTGn1YHPBG8lLybVw08v
	jdn8yRM3YjVtUOy8Dn83TxhMihuYh9lqGy6I1mEnN4LcR5IOqWjrpVn4uTxTQyqe3rbayib9falUi
	d1bfULEkQyGDecdkSkyXwtQDUxR3J6B5plxJD5SqikxR3lXU7jJc6AkoE4yd8nFwCIlS9e+0Yb9W5
	p6yYXTu7IRlTcWbLwWcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC2e-0000000GyB5-46oV;
	Thu, 17 Dec 2026 14:01:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC2d-0000000GyAZ-2hOh;
	Thu, 17 Dec 2026 14:01:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 24DC841724;
	Thu, 17 Dec 2026 14:01:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 398521F00936;
	Thu, 17 Dec 2026 14:01:01 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] PCI: rockchip-host: Fix hibernation with endpoints
 in D0
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Igor Velkov <iav@iav.lv>
In-Reply-To: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
References: <20261211-b4-rockchip-pcie-hib-v2-1-22ec8411a23b@iav.lv>
Date: Thu, 17 Dec 2026 19:30:58 +0530
Message-Id: <179751605840.62896.434814466559273117.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5938;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=dEx4xBdsSpuhtRTKHX1XYBuX+jZIE6+Fwc6AScy2rc0=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI+sdt1yhj4W4TlrT/j6mMBzp68cJGMum7zbJu
 rv2hBRhUmaJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayPrHQAKCRBVnxHm/pHO
 9ZyBCACA+SG9hEjqzWmbIWgEastfzBp3jEFmVQyCqhiswQ8P+iKyn+/vJZ+LhJPiXVKFTr5mIBy
 b8O5tWAC5xIJY+9r6cBWe9MDfcPNqKsencBSEooRBU2NRJKmWx4j56q1Qlc18SeL69Gn/3xB6hT
 2Y+j+ouU05jkIzAv1Y6lZGkGzlaPKjCW9xZQZthNRx6znXje95qsA5IQvWqlkAAH5cPsLkDL2wb
 1HI5U/6WKHKU1KRWjmtxk0SMp0GqKo53cKrvONFx0702rnf9Y7AuFFfgO4msVWDRcWqaE5bpC+k
 SCAHu1ChnThJnUUPLf/sM9wBR/dYwkOFnoxjkWbE5vnK/rj+
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: Rob Herring <robh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org, Shawn Lin <shawn.lin@rock-chips.com>, Brian Norris <briannorris@chromium.org>, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, Bjorn Helgaas <bhelgaas@google.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, linux-arm-kernel@lists.infradead.org, =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 03:51 +0000, Igor Velkov wrote:
> The driver runs its suspend callback on every system sleep transition,
> including hibernation freeze and the quiesce step of the kernel that
> loads the image. The PCI core leaves the endpoints in D0 there, the
> link does not enter L2 after PME_Turn_Off, and hibernation aborts:
> 
>   rockchip-pcie f8000000.pcie: PCIe link enter L2 timeout!
>   rockchip-pcie f8000000.pcie: PM: failed to freeze noirq: error -110
> 
> Outside firmware suspend, broadcast PME_Turn_Off and power the port
> down only if pci_host_common_d3cold_possible() allows D3cold for the
> hierarchy, and skip resume if the port stayed up. This also keeps the
> port up across suspend-to-idle with an endpoint in D0. Firmware suspend
> powers the port down as before, because the firmware may cut its power.
> On restore, power the port down and bring it up as on resume, because
> the kernel that loaded the image may have left it in any state.
> 
> Fixes: 013dd3d5e183 ("PCI: rockchip: Add system PM support")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested on pci/next of 7 Dec with this patch, before the firmware suspend
> check was added (it is false on these paths), ROCK Pi 4A with a WD SN770
> NVMe: 5 of 5 hibernation cycles restored; s2idle 10 of 10 with ASPM
> disabled (NVMe in D3hot, port powered down) and 5 of 5 with ASPM L1
> (NVMe left in D0, port left up), the NVMe readable after each. Deep
> sleep does not resume on this board, so the firmware suspend path is
> untested.
> ---
> Changes in v2:
> - Broadcast PME_Turn_Off only if pci_host_common_d3cold_possible()
>   allows D3cold, instead of dropping the freeze and thaw callbacks (Mani)
> - Keep powering the port down on firmware suspend
> - Keep the callbacks listed one by one, now with freeze and thaw:
>   NOIRQ_SYSTEM_SLEEP_PM_OPS() followed by .restore_noirq trips
>   -Woverride-init with W=1
> - Drop the comment above the pm_ops (Mani)
> - Say "Fix" in the subject, add the Fixes tag (Mani)
> - Rebase onto pci/next 403f34154288
> - Link to v1: https://lore.kernel.org/r/20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv
> ---
>  drivers/pci/controller/Kconfig              |  1 +
>  drivers/pci/controller/pcie-rockchip-host.c | 42 +++++++++++++++++++++++++++--
>  drivers/pci/controller/pcie-rockchip.h      |  1 +
>  3 files changed, 42 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/Kconfig b/drivers/pci/controller/Kconfig
> index d246bbe37948..5685b501358c 100644
> --- a/drivers/pci/controller/Kconfig
> +++ b/drivers/pci/controller/Kconfig
> @@ -310,6 +310,7 @@ config PCIE_ROCKCHIP_HOST
>  	depends on OF
>  	depends on PCI_MSI
>  	select MFD_SYSCON
> +	select PCI_HOST_COMMON
>  	select PCIE_ROCKCHIP
>  	help
>  	  Say Y here if you want internal PCI support on Rockchip SoC.
> diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
> index 1e1556e436b8..285429225efd 100644
> --- a/drivers/pci/controller/pcie-rockchip-host.c
> +++ b/drivers/pci/controller/pcie-rockchip-host.c
> @@ -25,8 +25,10 @@
>  #include <linux/phy/phy.h>
>  #include <linux/platform_device.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/suspend.h>
>  
>  #include "../pci.h"
> +#include "pci-host-common.h"
>  #include "pcie-rockchip.h"
>  
>  static void rockchip_pcie_enable_bw_int(struct rockchip_pcie *rockchip)
> @@ -844,8 +846,15 @@ static int rockchip_pcie_wait_l2(struct rockchip_pcie *rockchip)
>  static int rockchip_pcie_suspend_noirq(struct device *dev)
>  {
>  	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
> +	struct pci_host_bridge *bridge = pci_host_bridge_from_priv(rockchip);
> +	bool pme_capable;
>  	int ret;
>  
> +	/* Keep the link up unless firmware suspend or D3cold may cut power */
> +	if (!pm_suspend_via_firmware() &&
> +	    !pci_host_common_d3cold_possible(bridge, &pme_capable))
> +		return 0;
> +

Still, if the link fails to enter L2 state during s2mem or D3Cold allowed state,
the driver should continue the power down procedure with a warning. Refer,
dw_pcie_suspend_noirq().

And you are not handling wakeup from D3Cold. Which is fine, but you need to
mention in explicitly in commit message and with a TODO comment.

>  	/* disable core and cli int since we don't need to ack PME_ACK */
>  	rockchip_pcie_write(rockchip, (PCIE_CLIENT_INT_CLI << 16) |
>  			    PCIE_CLIENT_INT_CLI, PCIE_CLIENT_INT_MASK);
> @@ -863,6 +872,8 @@ static int rockchip_pcie_suspend_noirq(struct device *dev)
>  
>  	regulator_disable(rockchip->vpcie0v9);
>  
> +	rockchip->powered_down = true;
> +
>  	return ret;
>  }
>  
> @@ -871,6 +882,9 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
>  	int err;
>  
> +	if (!rockchip->powered_down)
> +		return 0;
> +
>  	err = regulator_enable(rockchip->vpcie0v9);
>  	if (err) {
>  		dev_err(dev, "fail to enable vpcie0v9 regulator\n");
> @@ -893,6 +907,8 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	rockchip_pcie_update_txcredit_mui(rockchip);
>  	rockchip_pcie_enable_interrupts(rockchip);
>  
> +	rockchip->powered_down = false;
> +
>  	return 0;
>  
>  err_err_deinit_port:
> @@ -904,6 +920,24 @@ static int rockchip_pcie_resume_noirq(struct device *dev)
>  	return err;
>  }
>  
> +static int rockchip_pcie_restore_noirq(struct device *dev)
> +{
> +	struct rockchip_pcie *rockchip = dev_get_drvdata(dev);
> +
> +	/*
> +	 * The boot kernel may have left the port in any state. Drop the PHY,
> +	 * clock and 0.9 V references held in the image so resume starts afresh.
> +	 */
> +	if (!rockchip->powered_down) {
> +		rockchip_pcie_deinit_phys(rockchip);

Don't you need to mask IRQs here? PCIE_CLIENT_INT_MASK/PCIE_CORE_INT_MASK?

- Mani



