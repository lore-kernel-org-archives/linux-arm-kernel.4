Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C3C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 22:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2NAp/mJa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWWnDTkj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=reteWXtDpQoGHd4JdgG+HFSpHZNs4+Jf9PSh31oidEE=; b=2NAp/mJaPSXrewHZkpgaUZnJT8
	/tH5GZNaDgvXGTWmwU6yS8wKpHOrZepxAWpfCQ1YOybxGzx1CJKqGeRzIZL0sJG7CDv1sttIidPR4
	kRY5QDScce4SVzCwnbWef/PQwZxHd9c7ev4MwOiy6XHUVjorN+s8aEgyhqxGds15ndrtj5YrNyups
	CdvIw4/QwVAyL4jgaXFhfYFgxcqARAFAQwhEZVee0qdxoSObLTQTvrGxm7dKh2dm/wqgAj44E5EoA
	LzAhWLEk5ff/MyPLkDZQGBkDtwy0j9OH8ZJnQL1rSpt6SmomRtmouQD6b7vwVYcddqgbDEIm4Gl6p
	TeUQiSKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrGR-0000000FkIU-3nWY;
	Thu, 24 Dec 2026 22:26:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgrGP-0000000FkIO-1jkZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 22:26:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67FFC60126;
	Thu, 24 Dec 2026 22:26:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DCB1F000DA;
	Thu, 24 Dec 2026 22:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798151180;
	bh=reteWXtDpQoGHd4JdgG+HFSpHZNs4+Jf9PSh31oidEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hWWnDTkjmiGojQO3g5Qy4kXBjOyafpssSMxzdr5TGnKgn09t8zguNEt8G0UHqSPh5
	 ej0rXfly28GYcXK+8VF8ig08hecz1LeX1SHB3wsU9l32ijUZ8e/DODLljWu+TQXJdT
	 o+3Ol1vZ+RyxqDSfLf91uPNxccFZXLtkKeHVC3NS6hlEXZD7NhIJGH73sj5hyLkhhe
	 hD5o76rAhMK8yqD2yNTouEPoOuVHVjL6AGisyrL4nZBUEpHU05MJw57G3XfsiYHOL7
	 GFR8V6S4X9dFXBV7XjY6HfKmW1IyehW6mTXgCWf54UOeaGnAjgSkKXsb6xAFn3nAXQ
	 rjzVX/xZ8ZM7w==
Date: Thu, 24 Dec 2026 23:26:16 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Liu Zhenlong <dragonliu2018@gmail.com>
Cc: chris.packham@alliedtelesis.co.nz, jochen@scram.de, 
	maddy@linux.ibm.com, vz@mleia.com, piotr.wojtaszczyk@timesys.com, mpe@ellerman.id.uk, 
	npiggin@gmail.com, chleroy@kernel.org, grant.likely@secretlab.ca, 
	neelegup@linux.vnet.ibm.com, benh@kernel.crashing.org, wsa@kernel.org, stigge@antcom.de, 
	linux-i2c@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org.
Subject: Re: [PATCH 0/5] i2c: fix device_node refcount leaks in 5 bus drivers
Message-ID: <ay2a8DAIZUaER0yc@zenone.zhora.eu>
References: <20260815181204.2321-1-dragonliu2018@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260815181204.2321-1-dragonliu2018@gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Liu,

On Sun, Aug 16, 2026 at 02:11:59AM +0800, Liu Zhenlong wrote:
> This series fixes device_node refcount leaks in 5 i2c bus drivers that
> share the same bug pattern:
> 
>   adap->dev.of_node = of_node_get(pdev->dev.of_node);

we can just drop of_node_get() altogether. The platform device
already holds a reference to the node and outlives the adapter.
This is also what many other I2C drivers do.

Please keep the commit descriptions short. Don't use an LLM to
write your commit logs. Write them yourself and use the LLM only
to fix the grammar.

Andi

