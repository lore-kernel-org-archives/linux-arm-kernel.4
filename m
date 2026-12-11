Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70346606A335
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=riJRtscb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6icQT7S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KLP/Ok5LZZRWY4fNxJLkh4W10wTB1qZkqE8WjSdfLuE=; b=riJRtscbb+5a+xmWC6Hu4ZB1b5
	Vtcv24OLo1NCynrdiNrQEEYxTPI0u9egS0MYiaAiRarVv38/Rv+kgANYW1hzm/o+QYDN79Uxhk+Im
	rz+cPiHGF6xuQvjovgUHDnCnOEoapyNPQxksf5bjLlIIPhfVWmIsfStoA+cpD9n5uoLRRb/xBmZjH
	jNQ0MWJGeQl8hvQ/g3ASy9/6nNjWB+4ihWJm1+EBPu5msqAWXY51qNoCTCBlR2Mic5kGctq801W07
	dnqLc86zzDnZn7bsN2fuf3JUnjo1F3AEXoge//yV8azXilYdpbDJFhWgGEjn9opwfGtub9gBUXvQX
	XxD/3fAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18v-00000000tQB-2J9Q;
	Fri, 11 Dec 2026 13:58:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18s-00000000tPh-1qy7;
	Fri, 11 Dec 2026 13:58:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id B492B62CF5;
	Fri, 11 Dec 2026 13:58:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E0C271F0093B;
	Fri, 11 Dec 2026 13:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997513;
	bh=KLP/Ok5LZZRWY4fNxJLkh4W10wTB1qZkqE8WjSdfLuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K6icQT7SOUpESdzq0NPwPCgqE8rh3zQOaE0gG1dbwF+VPDzqG2pqrqEA/Kf5fFpgk
	 uZ6t5uZtli/eR7ILAgafQIbdaKoYXRdhYMFdmhB+I/AJdvKJdYRsUP4Rqxy50OHht6
	 M1Cix7BZILCuNEGf+0UifDHvB46EfxbLT1sQy4IjmjAnrX/59lWfQazRqnWyrOAC+M
	 fqDw7loTQJ6dp2B392ZDFrhAM/kiD2K/dud+2yZon2UslTmedSNDUFN5a/fyDSq9gs
	 8H+J5MHgOrfStCvk6BzZC9V40eK3H+LymSXUpS8BNTthlh1CwnU6pJTZyACbP1bZa0
	 sTidVXdiTQyZw==
Date: Fri, 11 Dec 2026 14:58:31 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Anatolij Gustschin <agust@denx.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Carlo Caione <carlo@endlessm.com>, 
	Chunyan Zhang <zhang.lyra@gmail.com>, Dan Carpenter <error27@gmail.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Etienne Carriere <etienne.carriere@linaro.org>, 
	Freeman Liu <freeman.liu@spreadtrum.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Joy Chakraborty <joychakr@google.com>, 
	Kevin Hilman <khilman@baylibre.com>, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Orson Zhai <orsonzhai@gmail.com>, 
	Patrick Delaunay <patrick.delaunay@foss.st.com>, Randy Dunlap <rdunlap@infradead.org>, 
	Srinivas Kandagatla <srini@kernel.org>
Subject: Re: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by
 Sashiko
Message-ID: <ru5ddwf5en4menrctluk4qry2y4unfsfc2o3orw4fepmtmos3u@kdybac4gjo4d>
References: <20261210134717.2443039-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:46:20PM +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses nine Critical and High severity reports across
> nvmem core and provider drivers, rebased onto linux-next (which carries
> the clean char-misc-next nvmem tree).  The fixes cover Amlogic Meson
> SMC size and short-transfer validation, nvmem sysfs attr read
> underflow, Spreadtrum partial-write OOB reads, multi-byte bit offset
> and word-aligned cell writes in nvmem core, 93xx46 alignment, locking,
> and DMA-safe command buffers, and STM32 OP-TEE session teardown.
> 

Looks good now LGTM.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

