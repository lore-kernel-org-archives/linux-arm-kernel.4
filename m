Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995D3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 20:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sd9ub7uy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/ocQLzt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7RIaQOSNeLHvyTcguK1qW6/xtLOgWLsaBSa2pMxGexk=; b=sd9ub7uyzF9McmxQADzW0aN2MY
	fh7aKlRPAD4ShQa31Wq97cyEEJOj2QWZxPa6aq1l9/Xb5iPehI5nT+fwkEc/jzawKhH62s4rklM1a
	oLPX7ImOPC/4R7YireYS+uFBa5w/fj30eilZTRibU/H662GtpEmKiHEkOyzuhekoxp9fcBBkAecqW
	uEHWZ12UpvlsPHrXcM4kOLyQ+YqHA1p6qsoKlrdT2GonWQ/QMg/tTZKwSQSkTLgUC5Mivh3/cGLXY
	l/keDlu6on22Fd3uMelbPKuiCZQtPIjoovjLu+M2o88doEjaFcj+X9wHTL9bpdzZXgqi4CLkTR2az
	ai4AuYsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgT2D-0000000E66H-2e81;
	Wed, 23 Dec 2026 20:34:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgT2C-0000000E66B-0aEi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 20:34:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A33D041397;
	Wed, 23 Dec 2026 20:34:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4EA1F000D9;
	Wed, 23 Dec 2026 20:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058043;
	bh=7RIaQOSNeLHvyTcguK1qW6/xtLOgWLsaBSa2pMxGexk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V/ocQLzt5OIZe89cuVXsfe0vwdK4/R+w0l8m4gW5rsiYC91N7tpvWDQfyGvvKJTEJ
	 B60UWxMcuOWIDEzdXVVfVtF4dVOFVgLSg2fb9jVTgQalfk9Q3SuiMzPHqU/ZqmcQi4
	 cE4ORak6XbpeiikH8IaKmUGvKNsTqtOccTpvZdws4AhDq3TIGpLa1OagKPmtaebhZK
	 2/EfkXxN3nlkkLZMT5U6M2xg3y7NPWMuN2vaF2wLw8Q9G74YqKTBb4Zkp0uz5WQ4C/
	 mbJ+BGkcLp/lPBD3QC7oQn045wqLDu3/90mahMFV3JQoSXf3NJujR0DtJ6qKgAeGqU
	 JYr+XRhorEhXQ==
Date: Wed, 23 Dec 2026 12:34:01 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing
 bytes
Message-ID: <20261223203401.GG6642@quark>
References: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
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

On Sun, Dec 20, 2026 at 07:09:42PM +0530, Shreesh Adiga wrote:
> Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and use
> tbl with bswap_mask like x86 does with pshufb for reversing the bytes
> of a vector to perform equivalent of rev64+ext.
> 
> This improves performance for 4kB input size and observed around 15-20%
> speedup on Cortex-X925, X4, A720 cores using userspace benchmark
> for the same logic.

Could you clarify whether these results are for the p64 path, the p8
path, or both?  It would also be helpful to test smaller input sizes
such as 16, 64, 255, and 512 bytes, since this adds prologue overhead on
every call.  If you can run a kernel on that hardware,
CONFIG_CRC_BENCHMARK in crc_kunit benchmarks a full range of sizes.

> +	// bswap_mask = {0xf, 0xe, ..., 0x0}, the tbl indices for reversing
> +	// the bytes of a vector. The first 16 bytes of .Lbyteshift_table are
> +	// {0xff, 0xfe, ..., 0xf0}, so load from that and clear high nibble.
> +	adr_l		byteshift_ptr, .Lbyteshift_table
> +	movi		v8.16b, #0xf
> +	ld1		{bswap_mask.16b}, [byteshift_ptr]
> +	and		bswap_mask.16b, bswap_mask.16b, v8.16b

Since crc_t10dif_pmull is expanded twice, movi + and adds 16 bytes of
.text to save 16 bytes of .rodata, while adding extra instructions and
latency to every call.  Did you consider storing a dedicated 16-byte
.Lbswap_mask constant instead, or did reusing .Lbyteshift_table measure
better due to cache footprint?

Also, if you keep reusing .Lbyteshift_table, please update the comment
above .Lbyteshift_table to mention that its first 16 bytes are also used
to construct bswap_mask.

- Eric

