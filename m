Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A59606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qMiRzl32;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJiNUJCG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sabkpglovQxAsNlDmNv9gcD5aqS8CaBWlP3NYQhdux4=; b=qMiRzl32/Tl4+JQ9y15t1PwtN4
	Q+9DbxQK6aC5m3qSv1MZxbBKZioX6P11ukkji+iUoIb84FV2/knuibrMKvNGoj5QNolKNoWIQ3ff7
	afJKlG07l7fEqmxohF13n3dieKgNxheZbW4MN86sWuOjTW3ePWmUhxlujDnWEt/dNGj8evGbH5bz+
	YHM9u8vQvjCDY1RDF7aSHVtb0pWDBepM3IYkwbrTB0SlU3as9HivA/JpBl+RS2NJnOW5nWF088GKe
	cuCgRU+KrllB7GjMVgUcsjcZTwf3cDyv5e5kg+CF+C6RNZfIPxU7sk43/z2GaQah/+b+o8Jx1R2jV
	RCBXT8Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0N-00000005eOk-0ekn;
	Sun, 13 Dec 2026 20:17:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcpzu-00000005eA7-21eG
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 340E344E34;
	Sun, 13 Dec 2026 20:16:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9508B1F01567;
	Sun, 13 Dec 2026 20:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193002;
	bh=sabkpglovQxAsNlDmNv9gcD5aqS8CaBWlP3NYQhdux4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EJiNUJCGBdVdoQzc2IQvwz7adMGSo1UB/U0sURBJQyAfRI0UjCC+ikHuBJKSz0W8f
	 nSWpJtN1gPNMVyC+h2IXHq16uyUvCR7WI7PgPmG2oRxxn0NCZefc0NHY292tlxc5PJ
	 eb60NffBKOrLWRyws0qwapG8AfTouph2cdCFV64i3+zMoSlLfl1fW8jk4WhgFnRPfX
	 Y3yn1YIGQ7F3uivhV9SagUd2iQyqMafuveS4fR0eW6f89nkw7RnBvOd/n+JPcdNO7v
	 bDIBtINcjyLOg5UrFdrNLTqNixze49FMS/jL7s9NcWQhSXFYqifsRwk2Mltz4MQwGC
	 AYCdwWmDNB0/g==
Date: Sun, 13 Dec 2026 20:16:33 +0000
From: Will Deacon <will@kernel.org>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	james.morse@arm.com, rppt@kernel.org, arnd@arndb.de,
	kmehltretter@gmail.com, dapeng1.mi@linux.intel.com,
	elver@google.com, enelsonmoore@gmail.com, bp@alien8.de,
	jlayton@kernel.org, catalin.marinas@arm.com, sean@starlabs.systems,
	suzuki.poulose@arm.com, tzungbi@kernel.org, kas@kernel.org,
	wenst@chromium.org, steven.price@arm.com, tzimmermann@suse.de,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, vladimir.murzin@arm.com
Subject: Re: [PATCH v2] arm64: sdei: add sdei_nmi.disabled= to keep the GIC
 NMI path reachable
Message-ID: <ax79IVtfs9Mt3UR8@willie-the-truck>
References: <20261125080812.1225194-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125080812.1225194-1-ruanjinjie@huawei.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 04:08:12PM +0800, Jinjie Ruan wrote:
> While the SDEI cross-CPU NMI provider is active it claims every
> cross-CPU backtrace, so on a platform whose firmware exposes SDEI
> event 0 the irqchip NMI path can never be used.  There is no way to
> opt out.
> 
> Add a boot parameter "sdei_nmi.disabled".

Do we have to have a cmdline option for this?

The previous discussion that happened before we merged the SDEI backtrace
support [1] indicated that FEAT_NMI is the better option here. So if we
have FEAT_NMI, we should prefer that without relying on a cmdline option.

If you want a cmdline option, it would be about forcing SDEI backtracing
even when FEAT_NMI is available.

Will

[1] https://lore.kernel.org/all/amiDoZdszC1pB6Z2@willie-the-truck/

