Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607E3606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 14:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+WIojXD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/8SKC3QXpPnBJ/Sui4pJj2HoYZCLUVK5NxQDqu+tJk=; b=j+WIojXDML8JCn
	ZrOPsmoxrBDnyuFPMoDD8ptOE7BPq3oAty+QdLVpR46JdMarktO7uekNPC/RE2iF4DjVE2dp9gEjh
	aga+ZW12AzZ1yxOlZMSXuBhQ3vXB1Vua7WRPEwL28wdM8zZq3SgDteHen4CHidb5LfVmgyiTItr6b
	099ieKcCpIoVOHYx/h2McW94GJ0UmfZ7ZTlABgrp14r2A68IekQ9jGBzIUj2Hp7zIQCFy01zJCPEY
	JcIZUohKTQL25PldbiepHyphQCxCz89ZIrkDKRYidu8KbmyPQn2gL4UMBS+kEPmUGUCFyXmQGQqlV
	Dlxvy2Y/pPvvVwLDEQXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfXU-0000000262d-20Sh;
	Sun, 29 Nov 2026 14:06:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfXP-0000000262Q-2yaF;
	Sun, 29 Nov 2026 14:05:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3372612C0;
	Sun, 29 Nov 2026 14:05:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442461F000C1;
	Sun, 29 Nov 2026 14:05:48 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v5 2/2] PCI: rockchip-host: Make the PERST# inactive
 delay configurable
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: =?utf-8?q?Enrique_Hern=C3=A1ndez_Bello?= <ehbello@gmail.com>
Cc: shawn.lin@rock-chips.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 mani@kernel.org, bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, heiko@sntech.de, dlemoal@kernel.org, iav@iav.lv, 
 devicetree@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261104215848.2087944-3-ehbello@gmail.com>
References: <20261104215848.2087944-1-ehbello@gmail.com>
 <20261104215848.2087944-3-ehbello@gmail.com>
Date: Sun, 29 Nov 2026 19:35:45 +0530
Message-Id: <179596114526.2288.5995800864070065544.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3991;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=d6YSChAbznMno5lFiMHTarq+6pauJNlHzy0A/D8cGVo=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDDE8rVpryXEdPORl299LL8YgtiOf0aL81Av2+
 cf6DRvb5fGJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCawwxPAAKCRBVnxHm/pHO
 9dg4B/wLSwe7Sr6bmGoId3HkjHWWko0Jm18OYv6FuAbH54zANC+SW55eYguoawzZbnZiyEFH7VU
 SGjDwA4BTJGeq7eV+yk4IdLHuRyA4dhSVjEkjbFb9WoXIP1q0aLF+/ddF+/VnpEp9rYR6NedrXE
 fWO54tfU9v8tUhNpUQlH2TAF9+cCQmBj7dne6BbxFgYIzeHDuNXXMI/CvcUc7HHiCQUuhaSF6W6
 JNPjo9b3E0hAW289rkSN9RzpJKCJxPJ3ZK/eRs5sW+CVLDQyN/M9gh+Cwq+QEBFJw6EaPk51cyn
 zRzZteCLhhmzlPF0gOXk87RcmcDf3yjflKEGDYCMJG9Q14qO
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
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-04 21:58 +0000, Enrique Hernández Bello wrote:
> rockchip_pcie_host_init_port() waits T_PVPERL, 100 ms, before releasing
> PERST#. The GPIO is acquired with GPIOD_OUT_LOW early in probe, so PERST#
> is already asserted when that wait starts, and the wait therefore sets the
> reset pulse width as well.
> 
> That suits a board which powers the slot at the moment it asserts PERST#,
> but endpoints do not agree on what they want. On a ROCK Pi 4C carrying a
> JMB585 SATA controller, a pulse that long stops the endpoint answering
> configuration reads at all. Measured on that board with a single kernel and
> two module parameters, one sleeping before the GPIO is acquired and one in
> place of the wait, timing the pulse with a ktime delta across the two
> gpiod_set_value() calls:
> 
>   pre (ms)  post (ms)  pulse      trials  enumerated
>   0         0          1-11 ms    5       5
>   0         10         ~18 ms     3       3
>   0         15         24-47 ms   4       4
>   0         20         ~28 ms     3       1
>   0         100        ~108 ms    4       0
>   200       0          6-11 ms    5       5
>   200       100        ~108 ms    1       0
> 
> Delaying the assertion changes nothing, while widening the pulse decides
> everything. The slot supply on this board is regulator-always-on, so power
> had been valid for seconds in every row above, the failing ones included.
> 
> Rather than change the delay for every board, read it from the device tree,
> reusing the property names the Rockchip vendor driver already carries for
> the dwc-based controllers in pcie-dw-rockchip.c. The default is unchanged,
> so a board that describes nothing behaves exactly as before. Whatever the
> board asks for, PERST# stays asserted for at least the 100 us minimum the
> specification sets, which covers T_PERST and T_PERST-CLK.
> 

Sorry for the delay, but I'm still not convinced that what you are describing is
true. While inspecting the driver, I found out that the driver is starting LTSSM
before PERST# deassert, which is not common and may cause issue with the
Endpoint. When PERST# is not deasserted, the device is not obliged to respond to
any config requests. So it is certainly possible that LTSSM could be getting
timedout here and the 100ms delay can create an impression that delaying PERST#
is what causing the failure.

So can you try this below diff and see if it fixes the issue?

diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
index 5b071bdc4f90..6482ce075d05 100644
--- a/drivers/pci/controller/pcie-rockchip-host.c
+++ b/drivers/pci/controller/pcie-rockchip-host.c
@@ -311,19 +311,19 @@ static int rockchip_pcie_host_init_port(struct rockchip_pcie *rockchip)
        status |= PCI_EXP_LNKCTL_RCB;
        rockchip_pcie_write(rockchip, status, PCIE_RC_CONFIG_CR + PCI_EXP_LNKCTL);

-       /* Enable Gen1 training */
-       rockchip_pcie_write(rockchip, PCIE_CLIENT_LINK_TRAIN_ENABLE,
-                           PCIE_CLIENT_CONFIG);
-
        msleep(PCIE_T_PVPERL_MS);
        gpiod_set_value_cansleep(rockchip->perst_gpio, 1);

        msleep(PCIE_RESET_CONFIG_WAIT_MS);

+       /* Enable Gen1 training */
+       rockchip_pcie_write(rockchip, PCIE_CLIENT_LINK_TRAIN_ENABLE,
+                           PCIE_CLIENT_CONFIG);
+
        /* 500ms timeout value should be enough for Gen1/2 training */
        err = readl_poll_timeout(rockchip->apb_base + PCIE_CLIENT_BASIC_STATUS1,
                                 status, PCIE_LINK_UP(status), 20,
-                                500 * USEC_PER_MSEC);
+                                1000 * USEC_PER_MSEC);
        if (err) {
                dev_err(dev, "PCIe link training gen1 timeout!\n");
                goto err_power_off_phy;

Basically, I just moved the LTSSM start after PERST# deassert and increased the
status check to 1s as per the spec.

- Mani



