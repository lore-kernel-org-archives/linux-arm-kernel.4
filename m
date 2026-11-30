Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F82606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fT8+qFg3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SIFGrefp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cQCe9bdz36GDyJRDRJGnPfLu2E70FAO9siwELORQPOo=; b=fT8+qFg3T5eZnR
	rn2ahWtgQWTSMYGI9Q+pzxDYSFe6smJViEvWv7oxZKPs/sdM5P+3Thv3cOCo2WGTrJ1orEfzmhiu8
	KXnj6pI0k4C/Msk4mWFpSAX35MXTeYuL2KPjv2s3HRVnSKoa5c9e14Hb3xkAGv5zO3Xygj+rzQ0Jk
	Oxg9+/z9wP0gZP05HbU/AJN041JxlYJX/SBEOf7CWOypdP+DYTZZFHrw0Y6O8MFpeU0Ugb3bu2own
	dLxPnsyNqNHBtB1f0UZo2q7jyb2bZjiCACjo2tGIRwjUtmqEzpJtpIDC7TIj6HxiNEQoTDQJPgk4g
	n/IIFPy+fJVOY7BqhMgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kv-000000057H9-0T48;
	Mon, 30 Nov 2026 15:57:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3kH-000000056m4-45FY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:56:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 37F7444F64;
	Mon, 30 Nov 2026 15:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CD81F00929;
	Mon, 30 Nov 2026 15:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054209;
	bh=cQCe9bdz36GDyJRDRJGnPfLu2E70FAO9siwELORQPOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SIFGrefpD8lDaRqk/BsTsElHImUcrmkU1RsyrJWGLEaxmHXBxOmKl+WmV/a9IZK8l
	 ctpSuuwa1CH9jiKjGCHsgCJVIVLauYoznXVGAnxkyGmZuC7Z7bkvet2X2cAR++0+Ih
	 1FF3sBkwnqYchXWXaXsiuYz71wnSiT4C0vxqQs15Z2UA6a+XNPkamR5L4GNaQEGnmW
	 tARm9FXbtop8m5REQ8EjdyBJbtwvcEQ4/8jtflcyVWiSDXqN1XlkZRQf2KSp/yZJgA
	 jbA6MIItvutjwU43ZP44LniKQl+TbugQgJCyOC2iEpyzWM4xi/Gi1xVamp81JtTCpj
	 ZRUCzPPB3C+YQ==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Liviu Dudau <liviu.dudau@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Yuho Choi <oss.patchbox@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Nicolas Pitre <nico@fluxnic.net>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: vexpress: Fix device_node reference leak in tc2_pm_init()
Date: Mon, 30 Nov 2026 15:56:38 +0000
Message-ID: <179605414123.2035276.3718832805260947589.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124153755.338370-2-oss.patchbox@gmail.com>
References: <20261124153755.338370-2-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 24 Nov 2026 15:37:35 +0000, Yuho Choi wrote:
> tc2_pm_init() looks up the SCC node with of_find_compatible_node(),
> which returns the node with its reference count raised, and passes it
> to of_iomap() and irq_of_parse_and_map(). Neither of them keeps the
> node, and none of the function's exits drops the reference.
> tc2_pm_init() runs once as an early initcall, so this leaks a single
> reference at boot.
> 
> [...]

Applied to sudeep.holla/linux (for-next/vexpress/updates), thanks!

[1/1] ARM: vexpress: Fix device_node reference leak in tc2_pm_init()
      https://git.kernel.org/sudeep.holla/c/0cf1a28963b5
-- 
Regards,
Sudeep


