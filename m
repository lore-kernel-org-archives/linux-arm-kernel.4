Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38E6606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WDIIFttG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdsnaMZd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/RgFbJqtCMzGcOSACcbHUw43npNHPV+DY5M+HEndPZA=; b=WDIIFttG/Lf69Zm2qTPIyGHdD/
	WYunc9II2QMFa1SUZ+302eFXCYEhm+ZtauGwP0XBSFK0Vdz+v9NxJN9ARRa9BBfQYD2WAP9ql5cX9
	omfpYotETy7IOcphLQ2zWg+ODVbf+ePKdBz6RzYrq0dzhV9866dMWYsby7dOu66ECKCnFBClmc+Le
	gk9Nnnnu6micT2p24BdWdt3YlTM/8bVtFhUtogiH4Ks/pYGl064hymVbzySltJVhbo8vaYStT6eFo
	SY7scmEYO5gJNrC3OxyRqQh9OpUpiWGDDcNTiFLYexr5VrjUc364sESwrZDxkPdlz1GZEf355nh+r
	EoETvfug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSr8-00000000L8m-2wQX;
	Fri, 04 Dec 2026 12:57:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSr7-00000000L7g-1oZE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:57:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9FCDF62902;
	Fri,  4 Dec 2026 12:57:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796389060;
	b=b0u4GSpZyeYFLBoe62fYnHlv99DinqlbdI/uegD73DRytKZBv6DgKPp4JAUd/8RUOpdX
	 J3utZs4LWSo0iJnm3v76EzOX10ZfHERcSHcnKjQcBMy4xzQJvC6Uk0kOaULe7o4m3N8U2
	 yXvPSTKxd4EL11E6KkdoIxDexwaGsFvqhi5tOeWEeDhUrsg0f6Y1IzXu/zlHTFcXKnZx6
	 xuiUI1p3pbTnpa7MMYJS3RJmBqBDy5ARl0XYMzZyj+A2IHrhrbjDMlnVvBSxvYGgIjIP1
	 EfTl6gjygoGkbPkdJIn5g7yzY6R0QKLJMG/GqgOEVWicsGtGy/taJvba08RTgOSGiAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389060;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/RgFbJqtCMzGcOSACcbHUw43npNHPV+DY5M+HEndPZA=;
	b=D1PoGmlJ15vMTdAlZ2dEh4hdmIBSXxDT6tfCtZUZr1eIDJ8isXCnyQGdAN2ASPKEgBrj
	 2q8ntkS1XhPa+GUD/olEwVWWuiNpqBbXnK1ld9/ATflPXK0hxBMZTSmYk5aCb7OJ5rMkJ
	 kFwnHFUbNSmxIvORwp3Y5aOrOU374TQkCdiRnqGw8JXdpGQS91Chb7upmvXeEQ93fvD+q
	 1uhSXwTOkL51YhsV0WRZJqmaLUDmm/A+A3+ynNjut3T+BRIdtsWmksj7CsdlGVLJc8Tx8
	 fvnzGN5HjkEiewSYZR45ETNj4v+R22Xt87t+IWDzQ+AoxK+TY4ummSZVP+V+KHu3WlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 921CD1F000CE;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389060;
	bh=/RgFbJqtCMzGcOSACcbHUw43npNHPV+DY5M+HEndPZA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kdsnaMZdrhwZe+0SH0Nfm2eMgLQefgiNT05dC3C/Un6UXxAOKjQmyTvAmiPuQYGdp
	 oVnKYz3YbbBXiiV3wVanj5Bt91cwwq7GN9sa46C8BbnckZasVQawBh8s+8zKVGXh8X
	 QYJILp9ViyolYu4yejfQrp3w6WxoRB7PeNuEbT3+su1JZ1raw8OwOOFr8mu/36g4KV
	 qyP0xYG3+275WL0TpdEH4aCtllRCy5DiPgf1fP6/bTzAcRcpBXYDkmWw4yPLvpFFHd
	 Kl0+XnrRAb7zXlZ4xHRmyAY2Y2cNrNW+tF6W3jC10St9tT35mn3HIhlKdl1STwint9
	 Ay7u60ik8cDeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 21D5C4DAD7;
	Fri,  4 Dec 2026 12:57:31 +0000 (UTC)
From: Ghennadi Procopciuc via B4 Relay <devnull+ghennadi.procopciuc.oss.nxp.com@kernel.org>
Date: Fri, 04 Dec 2026 14:56:48 +0200
Subject: [PATCH 3/6] MAINTAINERS: Add entry for NXP S32N79 MRU MSI
 controller driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-s32n79-mru-msi-v1-3-e66f9b0dfa79@oss.nxp.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796389049; l=988;
 i=ghennadi.procopciuc@oss.nxp.com; s=20261113; h=from:subject:message-id;
 bh=ysf/E5Rewp3q+zPJ5qlmvr+yMHQG5WnF2t70LhIMH4k=;
 b=Cs3TCIBzs8eO+EwrDl+m5cixyFTDAT34jUwjTY+oJ3tDF2RWxJ9kPsPpn8Vmd6f9S03Wdzd+z
 CuljHLVygGtA33g1olCZLYvdk4BlvnC3VqKro6KtkHZS70SkOib8AIA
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

Add a MAINTAINERS entry for the NXP S32N79 MRU MSI controller driver and
its devicetree binding.

Signed-off-by: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36b6d..460891cd8e4e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20397,6 +20397,15 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
 F:	drivers/extcon/extcon-ptn5150.c
 
+NXP S32N79 MRU MSI CONTROLLER DRIVER
+M:	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
+R:	NXP S32 Linux Team <s32@nxp.com>
+L:	imx@lists.linux.dev
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/interrupt-controller/nxp,s32n79-mru-msi.yaml
+F:	drivers/irqchip/irq-mru-msi.c
+
 NXP SGTL5000 DRIVER
 M:	Fabio Estevam <festevam@gmail.com>
 L:	linux-sound@vger.kernel.org

-- 
2.43.0



