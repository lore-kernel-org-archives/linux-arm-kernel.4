Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD1E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dDLNKatk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGva2MYp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q06UPVb8Jxpe3GTv5PV4XxoEVUKUwANu9/bQuRA8WVs=; b=dDLNKatkzqD/oyqoTLWHfCp8CQ
	Mbw9W7Yn+gJU7IHmW27eerGBcq+cwtZHYoAAZXXYYF2DoGuxHpiLRt0kNPRIn7eFU5TeqVDCIOTql
	uuhvHQKmvHYSzWc4ZFyjMkT9n5p00FLlVUvrGX79TUzOuQXsY2khw8LFUJhqFjqLL0otiqB3zX0l6
	HfAoQtuYh0Ti3k/hFnMMwBjF+Cmb1VoOfv7zmbVZ6ZM5/Ho/JY/AVvjRURO9iWSAocUPsnS8a3X80
	vJdI6OWiz7H+t35WHHa+6ZakEv89EPBYOW2Nfs8PNNPUdWmlbWTHNa41c8tYGWS2LtoTBWzT1NMcu
	KldO/QRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSrT-00000000LGR-0PZ2;
	Fri, 04 Dec 2026 12:58:03 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSrG-00000000LDD-3Dzq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:57:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 835C6448C3;
	Fri,  4 Dec 2026 12:57:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389070;
	b=r9Y0FguZlEzrdH5F3AK6aVNB5UCvkVm/JVGE9bU8/SknunocC1q4cxIbwj/N9MI+Nbqk
	 NhpcBc0AYdi07mL/xE/bVxWdVXtAdIuHHIFkyE1IPxshBC1uHel1zwtGiAIomcXf2Uj6D
	 Ix14J5f89GTZWBNuxOnG/UFRXklJZ/bbdoC+eZ8h2XUNtEfbrsebjlkGkqTAwWit9xWd2
	 z6vKtb/1bNQ/dj1LF5QvKkJonk7vXCCANYly2NTG59IwusXbqmTqrKSe0lD+BEu1O/tAY
	 IJBKNg7CsrFdsijm0ZtBuBYieKBkC3EJbEv2ZbG+VTcNJQXi5U/HTISDoTt4ea9cFMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389070;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q06UPVb8Jxpe3GTv5PV4XxoEVUKUwANu9/bQuRA8WVs=;
	b=1HMBLbORTlASBGkGbFGwBHAg4/sRx/OwbZgkbMHK9MFxzvbMk7GU8o+S+hvld8103EXK
	 yHh5veiKDT5YAKRIB9Tc0X4eY8koGsPx2D1/aQBZPXGwRm6s5+/XPfYsvENqdM4DmH82d
	 rbL8KIWdN48g2gKg6f3kWIJa/nTf9G3K0YuG06LZ1P94ITXr09EiPCGyXXzHSdx709AB3
	 nfNejZIjr5M6fHx4KMrzyHGTM9Y5txWqJijuoPOQHZJa1h0DhuyCNpgfwKG6u9+ucYvCn
	 Y3DzmAAnDBDSgOCbz0k6gp4YP4TAwai18uwiwoTkTAgYwTKOLJN/CcBjAcIIkd2H5dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D81B71F00934;
	Fri,  4 Dec 2026 12:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389070;
	bh=q06UPVb8Jxpe3GTv5PV4XxoEVUKUwANu9/bQuRA8WVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oGva2MYpe3sC/FViNvtiDM7U8qLtvBn8SqnO2XZB/yCnszHUp5EwFEdDjlLLwiaaj
	 JnM1XhBLRXRLLAp0gvSGdRGG2AQ7aEEs3+snex2ryNWNXFvuU6XmxKBtYOio5NsFIV
	 CBz9toE6ezvpD6nH/B93NE5MULoAeERnQppxr8Wvg+YGhyRkBxzVaJz4bWaGxVLJo6
	 8Rt1NJBmcETgso+fYLeqA/z0kkA8ueyDwD7ZpAfnqz2ZEHzzl6VIKnDgVfOW3VMFap
	 Dscb83XduDB1Kb1pyTaH66xr/Xhjr0M3qQuNr95IQYGhiIivQ3pAx823ldnnZl9oCu
	 mHVwrbwFjMnIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9B1454DAE3;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Fri, 04 Dec 2026 14:56:51 +0200
Subject: [PATCH 6/6] arm64: dts: s32n79: route the NETC IEP18 MSIs to the
 MRU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-s32n79-mru-msi-v1-6-e66f9b0dfa79@oss.nxp.com>
References: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
In-Reply-To: <20261204-b4-s32n79-mru-msi-v1-0-e66f9b0dfa79@oss.nxp.com>
To: Thomas Gleixner <tglx@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Conor Dooley <conor+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, 
 devicetree@vger.kernel.org, NXP S32 Linux Team <s32@nxp.com>, 
 linux-kernel@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
 Radu Rendec <radu@rendec.net>, linux-arm-kernel@lists.infradead.org, 
 echanude@redhat.com, clizzi@redhat.com, aruizrui@redhat.com, 
 ghennadi.procopciuc@oss.nxp.com, eballetb@redhat.com
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389049; l=1268;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=HMqhsDKiS60iUPP0jbpl0xeDd6OG9/exQkfY5acN//g=;
 b=Ov3OwTOF/Z9PjvTl7IrkRMdNTtC9YTNLXXFD/J1lSurTkp0WhWqCLuLdpO/LaTN/t4kKLVVxM
 lSAf8daPOIKDVqNlsjuLVNW38wYY7RCbZ3NGWWoHkG9CKg8h+stQ+eC
X-Developer-Key: i=ghennadi.procopciuc@oss.nxp.com; a=ed25519;
 pk=hNLk4ZpONFOVJg3NdDWRU2LtaL+HBg4W2I1KU0+XBmo=
X-Endpoint-Received: by B4 Relay for
 ghennadi.procopciuc@oss.nxp.com/20261113 with auth_id=1509
X-Original-From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ghennadi.procopciuc@oss.nxp.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>

On S32N79, a hardware erratum prevents the MSI writes of the NETC
endpoints from being translated by the GIC ITS, so their interrupts never
fire.

Replace the msi-map of the NETC IEP18 bus, which points to the ITS, with
an msi-parent that points to the MRU MSI controller. The MRU does not use
the requester ID, so no RID translation is needed. msi-parent also lets
fw_devlink order the probe of the host bridge after the MRU, which it
does not do for msi-map. The iommu-map is kept, because the MRU driver
maps the mailbox pages through the SMMU.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/s32n79.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/s32n79.dtsi b/arch/arm64/boot/dts/freescale/s32n79.dtsi
index 7a26688d3538..15c0591919fa 100644
--- a/arch/arm64/boot/dts/freescale/s32n79.dtsi
+++ b/arch/arm64/boot/dts/freescale/s32n79.dtsi
@@ -167,7 +167,7 @@ netc_iep18: pcie@241200000 {
 			device_type = "pci";
 			bus-range = <0x0 0x0>;
 			iommu-map = <0x0 &smmu 0xc0000 0x100>;
-			msi-map = <0x0 &its 0xc0000 0x100>;
+			msi-parent = <&mru_msi_controller>;
 			dma-coherent;
 			status = "disabled";
 

-- 
2.43.0



