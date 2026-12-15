Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A1F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FxPtuyjQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8HPclMl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9MD+j14H9C0qKj0z4g4dZZ3mPuWUcDAe0yy0Bg1fpIU=; b=FxPtuyjQgTzCtNHsnQhaaYlnJN
	BcO8Q3ShwcNhM+Ro2k6L2/uy58NpXkDxUJL/9R5jBwIazDG6hOJsGrN2M523yHIAXY+c/6+X8+Gcs
	AFDuoQpA0UiV/e8znuK0ZYcPVGHlef1vSkMv3R4ksc8FqoyODph9g27Ym1mNA5ZtXk8Jtxgn7gUO/
	InFPJxEmJHfQMjkgPlGBzzx+Gj/R3xNX1jaweZAq7e5Mgx581lEJUHSTz0MrCFhXC726MCMrgsvAi
	D2BNF0GQvf63W6+wyPAp8pipfvwpyTrMObOdWbBKzZxyGSKJXUNUwyTdrc3YGY5HJWwubYTuObVHp
	OxsWYzXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPCY-0000000A4pJ-2tpb;
	Tue, 15 Dec 2026 09:52:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPCX-0000000A4p6-45uj;
	Tue, 15 Dec 2026 09:52:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B65BF41424;
	Tue, 15 Dec 2026 09:52:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524BD1F00936;
	Tue, 15 Dec 2026 09:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328325;
	bh=9MD+j14H9C0qKj0z4g4dZZ3mPuWUcDAe0yy0Bg1fpIU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d8HPclMl+qHQktiYXPY3O+Ikk3duGXjBxoOk/CCK1eDn6VckQMAwqWBh38aF3oIRp
	 cOT+QYTR2LNi/YSRwtxMw+DWYekfZ/P/3upi1ro6atJrMtC65/W2WpCI1UCC22PSWa
	 zhgnHqbL90x4/yaKi+mC0f8J351qUczwQwNVjLnheIrVOLM7tCCdyIonfMZd1o0KGI
	 Ux4hSloQvJiX2Rz+HnPl87V6GjVG4U+z+Em3x+vfKbVa/fIZfSNnzNL8QqIvBf5REy
	 CGBgaXeQsnRqGj7A9xb2G99r1MlPdB1zpWp4x/s4HaCIRUs+2ImcIBHBS5u/Lc8PTT
	 9h012OQ5UKzZA==
Date: Tue, 15 Dec 2026 09:51:57 +0000
From: Lee Jones <lee@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Anatolij Gustschin <agust@denx.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Carlo Caione <carlo@endlessm.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Dan Carpenter <error27@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Etienne Carriere <etienne.carriere@linaro.org>,
	Freeman Liu <freeman.liu@spreadtrum.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Joy Chakraborty <joychakr@google.com>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by
 Sashiko
Message-ID: <20261215095157.GW4353@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
 <179728879220.421093.3878366255626818055.b4-ty@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179728879220.421093.3878366255626818055.b4-ty@kernel.org>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026, Srinivas Kandagatla wrote:

> 
> On Thu, 10 Dec 2026 13:46:20 +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series addresses nine Critical and High severity reports across
> > nvmem core and provider drivers, rebased onto linux-next (which carries
> > the clean char-misc-next nvmem tree).  The fixes cover Amlogic Meson
> > SMC size and short-transfer validation, nvmem sysfs attr read
> > underflow, Spreadtrum partial-write OOB reads, multi-byte bit offset
> > and word-aligned cell writes in nvmem core, 93xx46 alignment, locking,
> > and DMA-safe command buffers, and STM32 OP-TEE session teardown.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/9] nvmem: meson-efuse: Reject negative or zero SMC size in meson_efuse_probe()
>       commit: 2acc090dad0e350b6c4af0f432f812939d05ad26
> [2/9] nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
>       commit: 2bdbc3500fe96789eb9360b9738a71cde00dc5ab
> [3/9] nvmem: sprd: Avoid out-of-bounds read on partial writes in sprd_efuse_raw_prog()
>       commit: 708608d43ebb06311e7f72e5e52e1986b3d263c5
> [4/9] nvmem: core: Handle multi-byte bit offsets in nvmem_cell_prepare_write_buffer()
>       commit: 135bc3e339c9d82acd5ec657c60bf94eba6bdc06
> [5/9] nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
>       commit: faecf6833113be7e513b42c0283b1914bbd4c7aa
> [6/9] nvmem: eeprom_93xx46: Hold device lock across erase/write enable sequences
>       commit: 03b12f9cc2b5f952dba0a9cabe80674858da6e27
> [7/9] nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
>       commit: 2a5fc36b55ee02795534fbbd9451abbc1cb1d4bc
> [8/9] nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
>       commit: 95b8bfa5001288da1eb52ddf689a00ea4fa05677
> [9/9] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
>       commit: 63b268a54b726430b613a61fd1582d8b20edfe3d

Superstar.  Thanks bud.

-- 
Lee Jones

