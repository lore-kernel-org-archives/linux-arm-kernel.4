Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E24B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XB/tYx9m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWAqPi/z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SZZ5Kcn9UMF0azZDUqy9E7PdrJ3/i7os0AjkXWxF+1U=; b=XB/tYx9mwbkUpUTQVSE3gqiG6t
	D1SNE7WISuEL3pl5FoereIbwZ/ZT3BbhypiHSjevOE7fyC0iHmggEf7j7j4im0Eo9L0VQ/2n2IjcQ
	injXkhCXUk3tPxu0HU4Xy5RiWiwY8YYEauMzQSbnpEwCV8EJmGnP/vIz6AYRhzBBAdU88LioiMRha
	qEFLv/1Kva7S7oKOwBXipZW6RDUs1gQRB2oMTso623l+dPnWp1cxlVydkEBXdK3EKuqKoQuMKttHh
	IcW/5x3gtOWgs7VeFAVjZddif5bhwgmTnwYsmlWkwtMPbFoGER02+wxg3SZNEB7fC3Z6dH8M2NeeG
	IU0OFwqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9dQ-00000008Ljr-16p4;
	Mon, 14 Dec 2026 17:14:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9dO-00000008Lji-2G8g
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:14:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2F4A242A1D;
	Mon, 14 Dec 2026 17:14:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1581F00936;
	Mon, 14 Dec 2026 17:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268486;
	bh=SZZ5Kcn9UMF0azZDUqy9E7PdrJ3/i7os0AjkXWxF+1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWAqPi/zpvKzThlepDmnqB6FHoVjyOwJZ9uOmq5vViZ0lDVU5jMhxQ6BNUuJtPBnc
	 312n9TG7LCVuxFabW4uadowb/7DmOAw5o2+nCrwpGpePYG1nlKkzcsHpNDwlQKcMY7
	 uwMmxoEbrTSMGzRMbWKH8WlMH91xdJI/fAPfP/BFFXxo37+jP61wDmcNZ8PZPRQfHy
	 Kzi6Nhv0B8qa6OUsj4m/1C13I/XifuhFTlUOMEg+6efeCOO8pzh/4efouGukPdI9a1
	 YWwu15CrroAdhzfveOepIVd6uQfMiNWDzF7sq9ESqFs+JNgcd2omdaoMZ6LDx/aL1y
	 TM/EQPQEXaA6g==
Date: Mon, 14 Dec 2026 17:14:40 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Brown <broonie@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/1] selftests/arm64: GCS must survive io_uring SQPOLL
 worker exit
Message-ID: <ayAkAC_MjtjzcuBA@willie-the-truck>
References: <20261214164711.300805-1-ivanrwcm25@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214164711.300805-1-ivanrwcm25@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:47:10PM -0300, Iván Ezequiel Rodriguez wrote:
> Same test as v1. Include linux/stddef.h before io_uring.h.
> 
> arm64 kselftests compile with -I tools/include ahead of the installed
> uapi headers. io_uring.h then includes tools/include/linux/types.h,
> which does not define __DECLARE_FLEX_ARRAY. That is the build break on
> arm64/for-next/selftests. This replaces e2c22fcab26a.

Thanks, but I can't replace e2c22fcab26a as the branch is stable.

Instead, I've added a one-liner on top to add the missing include. I'll
push an updated branch this evening.

Will

