Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE9B606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 19:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b5+2u5pF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOZrp9P5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lx+ym9U/E5fZ/LBf8QfXAx+PbT58/VohpOIhVt+t6Ic=; b=b5+2u5pFz9078b513YtuhdDzLm
	b3ncTmJoYaiuoxjnL+bD70ScRNO+BkTvBupVGYSBwJcNIuxeP55I/fwyvGcvwwVi0VZaXuCGDoIdT
	yfJsTIbme3zjCGxGtPrhfgnXwSQIiGwmh5IFPjPEtDTY/OqXLppDVdpbV/Ue+fwEcD7W+gg/cve1w
	rBFU0Q8PHfCjceZ/QR6mqFzYGSn1JO80r5DZXkDDfzDX2u3mFfA+p75N7D4TJ2fdcoUwjrS+Hg5D3
	KuG6nCOXMv3jvnbIN/nUGIv1xIsqQkioxDcOig19k58VTPzDOlOp4uv4MTilkNl1ecwkHKbls51vE
	aH1WYy5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZvv6-00000002q7O-1czo;
	Sat, 05 Dec 2026 19:59:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZvv4-00000002q6Z-49il
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 19:59:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0EB92612A5;
	Sat,  5 Dec 2026 19:59:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796500781;
	b=M3rAerBvPMP2rLaOYucBOwzfg0GyH8DbeDdF4hOhTlSLObYmuscXzMLx0cMekbTjwgM8
	 3iLYdOUh0sunP3pncSPCKfUoBqniudNS1K61YT/Erfs95c/wxeuHfi+IMc/3HpWN3e9hR
	 fmxbQG+hj7vzVElXZn+9gpeG4jRe4JgXk5sXD9856AVyrUPF1guPYFjp6zDWnCi9Xz3P6
	 Gzgv0M1Ydl6arlvIGz+UHonWX82gyPbD80SBMfbLGOZ5ua0BlVngfDpUSbqYcCPUaLinM
	 r6KEIllYQjrclWBIAJCLVtXYR+wu/HHtGU6WfNhv368T0z7fCmE+1lhgPtIlC1wqBMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796500781;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lx+ym9U/E5fZ/LBf8QfXAx+PbT58/VohpOIhVt+t6Ic=;
	b=yhKUyOKqmWRT6nJJWokVmwgfzylnIm0XJfLbmoGpndkDy/s68OBULS7DyUk87q6Xo77R
	 GzsJKF/huPcWL6KcEDZSe9MY+wCpkJZHdrkRVW6BF12BZy0VuPlf6XbdaXnvvvQ80gqdT
	 5eoEyT8eUBIoiAhwz4CjzXtvvj2maacCIPSNn1ODeeS2NaYP/azWk+B7RHpa6OEffSCi0
	 QA5eFwoWuie9XRLNOagVm1MeEjU2XPCpcENplPk6b2bkOWrydHBHqUp4RtJR+F5jjGg3h
	 sRejwUESU3Sw7oXchXGjTESy8++B1vIu39BI1igqXRI62Gft4e0CIAYon5toZdsAfsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 281531F00936;
	Sat,  5 Dec 2026 19:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796500781;
	bh=lx+ym9U/E5fZ/LBf8QfXAx+PbT58/VohpOIhVt+t6Ic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HOZrp9P5xLtFPH2UvO9zqde/trzWdx+67+UgyeCiM/3G2j0xQVb6BoOGWbh9wjjuq
	 DMzS5PJPJEUPcsdGvyngV6Hxf4WlXVQK4arDBTKZ9U36LmJX1lhnVzlr0AsERJE9Xj
	 lW5h2h3fNuiECYDIWVjVsPjIaynChBWpuRyTjs38Myb/vO9xae3KELnQrHBAKDy4Tn
	 rJzstDZnlwi+TZKlD8o/iYVeyhEfor6emD8wVz//vj4CAACJTC/zNMImdHg94gVjng
	 Nd9QkzX+cnrub7EncMbOUQMFmwHWg5eJ7lt+8XcZ+PL5IQsV219a0JqIkdOKehvnLo
	 2lAv8DYt0gg3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A8FC55047C;
	Sat,  5 Dec 2026 19:59:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 22:59:40 +0300
Subject: [PATCH v8 1/3] irqdomain: Pass temporary data to initialization
 callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-cs75xx-intc-v8-1-a8159d212d38@gmail.com>
References: <20261205-cs75xx-intc-v8-0-a8159d212d38@gmail.com>
In-Reply-To: <20261205-cs75xx-intc-v8-0-a8159d212d38@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Fil Dunsky <filipp.dunsky@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796500779; l=3272;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=lmP6mNjT5a7f7ChsIyWDWiSxPGiMYH79FT6ViiBi3L8=;
 b=ZdY1FLEvKBxwCjIUeCOGyhOkKQyQyolzvg1CKXBYT6SsaO0GFepAYvoTrQ67gy5iDv04ojQ/6
 6uLMxmnkOdOCEzsKPdQqHVlPb6BA48nBmDA0Y3RvlP1R7hKzHjeqE99
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Interrupt controller drivers may need the same temporary setup data in
both their generic chip and domain initialization callbacks. Passing it
through host_data requires managing its lifetime outside the core and
risks exposing the transient pointer with a published domain.

Add init_data for the initialization callbacks and clear it before
the domain is published. Callbacks must not retain this pointer.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Link: https://lore.kernel.org/r/87zeuoogwp.ffs@fw13
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 include/linux/irqdomain.h | 7 +++++++
 kernel/irq/irqdomain.c    | 3 +++
 2 files changed, 10 insertions(+)

diff --git a/include/linux/irqdomain.h b/include/linux/irqdomain.h
index d8caafcecc..2c5b9a2fe7 100644
--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -149,6 +149,9 @@ struct irq_domain_chip_generic;
  * @gc:		Pointer to a list of generic chips. There is a helper function for
  *		setting up one or more generic chips for interrupt controllers
  *		drivers using the generic chip library which uses this pointer.
+ * @init_data:	Temporary private data for the domain and generic chip init
+ *		callbacks. It may point to stack memory and is cleared before
+ *		the domain is published. Callbacks must not retain this pointer.
  * @dev:	Pointer to the device which instantiated the irqdomain
  *		With per device irq domains this is not necessarily the same
  *		as @pm_dev.
@@ -188,6 +191,7 @@ struct irq_domain {
 	const struct msi_parent_ops	*msi_parent_ops;
 #endif
 	void				(*exit)(struct irq_domain *d);
+	void				*init_data;
 
 	/* reverse map data. The linear map gets appended to the irq_domain */
 	irq_hw_number_t			hwirq_max;
@@ -325,6 +329,8 @@ struct irq_domain_chip_generic_info;
  *			domains are added using same fwnode
  * @ops:		Domain operation callbacks
  * @host_data:		Controller private data pointer
+ * @init_data:		Temporary data for the domain and generic chip init
+ *			callbacks. It may point to stack memory.
  * @dev:		Device which creates the domain
  * @dgc_info:		Geneneric chip information structure pointer used to
  *			create generic chips for the domain if not NULL.
@@ -345,6 +351,7 @@ struct irq_domain_info {
 	const char				*name_suffix;
 	const struct irq_domain_ops		*ops;
 	void					*host_data;
+	void					*init_data;
 	struct device				*dev;
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	/**
diff --git a/kernel/irq/irqdomain.c b/kernel/irq/irqdomain.c
index 4fdcb6df53..daa7894c05 100644
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -332,6 +332,7 @@ static struct irq_domain *__irq_domain_instantiate(const struct irq_domain_info
 	domain->flags |= info->domain_flags;
 	domain->exit = info->exit;
 	domain->dev = info->dev;
+	domain->init_data = info->init_data;
 
 #ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
 	if (info->parent) {
@@ -353,6 +354,8 @@ static struct irq_domain *__irq_domain_instantiate(const struct irq_domain_info
 			goto err_domain_gc_remove;
 	}
 
+	/* The temporary data may live on the caller's stack. */
+	domain->init_data = NULL;
 	__irq_domain_publish(domain);
 
 	if (cond_alloc_descs && info->virq_base > 0)

-- 
2.53.0



