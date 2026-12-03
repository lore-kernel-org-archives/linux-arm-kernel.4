Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A56B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 05:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4zzJpDOK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gf1sWc50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ARbip1GXTnYVUiHjq3vBN8lpc+484EYIsnKFNawjW0M=; b=4zzJpDOKZDzYz6OHPqjDqM95/+
	sE38uZlCPrdNygT2P6wZl8AHTK4mm/2kstWw64xELx7DBc5DxMngU6+AEjojUkL4U+yfHH8dlj/No
	HinSARJeCRJjsmjd7FAmxj9OAwAMA3PXJT+mvo7l6Y5HNlHEtj/uMTkngUwBKU9nCcRHHkZZdT6d1
	HOVicSKLQVg71ZhklJrQM/CQnfEp6EPZ9HhM7i5r153jKOPUQMO9O67qLz9YgSBvjHBQ39X1fACM8
	VSskkS4RUN83pJq/ZoKpb/pw5csEZCmq1cLN9keA5xrbiIUJNLVpKTQKS7dvQVTpr9Sh1A26M4uq/
	L/d0we7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzH2-0000000Da2g-0k85;
	Thu, 03 Dec 2026 05:22:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzH0-0000000Da2A-2Vcs;
	Thu, 03 Dec 2026 05:22:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57BEE41FA4;
	Thu,  3 Dec 2026 05:22:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796275345;
	b=J4HrahTlC7bcveQ3N4nzurVWifxbFFOkwd/z79+7xCDb+W3JllBDlXDjvOSqTPW3UQBM
	 51CaYZpP2bXBUfb0FD2j67zsuQO1wVd0l2HUNpVJC5VLrWrVD6bz4GYjhQFRZrpEHpFpf
	 y5Cm2kihLyQJEEDGapUoXuSQP+aOQc8iSvvsrogBVFdcWvyvDE5S4PShqs9kFkdExCrMl
	 T68IQZndZJ5zw7lX7r84w8gAHqEwtGzpcdMDBIINepY8dgUbdwskNe12ROBklZn3HmEJw
	 lAEDjY1DQoSF/C+JAvex+uc3DzlA1ZRAwGk5ZQh9SK1HhYvqpxH2hLrnadcrLVuC5rQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796275345;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ARbip1GXTnYVUiHjq3vBN8lpc+484EYIsnKFNawjW0M=;
	b=L3fZAhMD9kwUoSUi6+TAkpeif0LAa6grbcHnrXI6Q9IkHY7/MMYtLqT+O077wqPi9Agb
	 +aaNqlkhNE+6z5uEYYZ1M0UHEsxHuFDphLkcDOOmisipGNlMPXpst2cGg2lD+hn9dXY+0
	 eWHILKuC5f1oz4lzUozkjHyTDUyPftimabiZ6D5Qtq96xsuz9ZDF38au5nW1Iav1cKSSl
	 Ke3LHPvKnAmhmuwo7sGO0gFoM1uvl0pakzsqSPe065NrRbNR4q5hMUkx35Ccbu951ihDt
	 3hRkkM1oJpWBKLp4MzzETdlKXDDhy3bwxyrKU/VoqiWCxEBOifJCAmYaUGEZ7Xpe0Yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B88B91F00896;
	Thu,  3 Dec 2026 05:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796275345;
	bh=ARbip1GXTnYVUiHjq3vBN8lpc+484EYIsnKFNawjW0M=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Gf1sWc50fQCa7kwyxMXu9/jnLUkYK5V9fBuntNaUx0U9dEf3EDN5GchYAmQVklSF7
	 NVJmv08mI5MOAYCJsRjb6gwSGhx4XjzwGnSrdy88IgXB1AGd0YwZKLjMTOgyL9nIb8
	 QuB5/HXLm/221dan2K//q173uZXP4qD4pktaRfCYDzCILNRnd2tIkfD/KoauhpGP3N
	 0pk1uzLJYFsO6kzSEuXPcptXfBbXaXI3khY5dLtKSt8j04YgFcfB1lbl6UxZp95fiF
	 3PArAyzFcbOfarvsBw6NUh+mdyeiH8ZziX5zgBIrBBeP4Y6tBX16XLfP4yz6/c6ap9
	 NyrMl7koDaHnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1474F4F7EA;
	Thu,  3 Dec 2026 05:22:24 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 13:20:42 +0800
Subject: [PATCH v2] dt-bindings: serial: snps-dw-apb-uart: Add RK3572
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-add-board-ok3572-c-serial-v2-1-4e5205e92e43@qq.com>
X-B4-Tracking: v=1; b=H4sIACn8EGsC/22Nyw6CMBBFf8V07ZiZNiBx5X8YFn0MUh9UWiQaw
 r9LYevyJPeeM4nE0XMSp90kIo8++dAtIPc7YVvdXRm8W1hIlCVJVKCdAxN0dBDuqjhKsJAV+gG
 VUdSgIyZViuX/itz4z+q+1Bunt7mxHbIwL1qfhhC/a3ykvNs6KOW/zkiAgAYbVxVaEfO57w82P
 EU9z/MP6l9w48oAAAA=
X-Change-ID: 20261203-add-board-ok3572-c-serial-8b31f0d1e136
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796275341; l=1440;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=qAARlx264eMG+GLqpq+OxuW42qg7i8K1mcTKXIAKYY0=;
 b=Z1uSgmSAjeq6eMg0OuA747mpZekf/rSY+ARHSUUTaxNVLzgF6gg0n4l6WOdZXes3codTmPNBV
 hw+LlL7w6nPB6fzJqMUaO+ne2KMvYl7jkyv6LflFKjPYdWd4QpB9wy4
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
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
Reply-To: 1579567540@qq.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cunhao Lu <1579567540@qq.com>

Add the RK3572 UART compatible using the Synopsys fallback.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
This is one of the subsystem submissions for RK3572 support.

This patch documents the RK3572 UART compatible. The controller uses
the existing snps,dw-apb-uart fallback in Devicetree.
---
Changes in v2:
- Split the original RK3572 support series by subsystem.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..777abf72bcd0 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -79,6 +79,7 @@ properties:
               - rockchip,rk3528-uart
               - rockchip,rk3562-uart
               - rockchip,rk3568-uart
+              - rockchip,rk3572-uart
               - rockchip,rk3576-uart
               - rockchip,rk3588-uart
               - rockchip,rv1103b-uart

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-add-board-ok3572-c-serial-8b31f0d1e136

Best regards,
--  
Cunhao Lu <1579567540@qq.com>



