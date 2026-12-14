Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83869606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UqwqMD65;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpCgzuPb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kIjvR1X/gNViSLeMHSP9uj2IV2oCq09c7gPo6NeTzxw=; b=UqwqMD65il5cGD
	hg0e17JrpHOEkJW1E8YGDQSZQ59/jtumr0bNMd4uLqEy4SYI5Jle9bdEJpH0wjlATOqpn8bSNS7N9
	YSjGlfBl66/RhXbjENUiODb1lvKTQNvo3rCVvJtyPxbN+195xnBTyXqWTRY7537Kz5SUU2gUs5xz9
	3V+EsVbIjJyhBOpzUmkgJW2jkXaHrPRQhE6iTD3rqNWvBhJ1V5oUW9V9ng+sOyVOjwIcwf6UO3HUM
	WaPPvy3pXwGgn4lt4nBK7xfg+4kLF9nbwG7b+Z83tUQHiBCYzF8sLx0W+XJc1MZpSO+sZs0BZHQQN
	nUteBH9gevHTXrikEwSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEv2-000000095sv-2QKl;
	Mon, 14 Dec 2026 22:53:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEv0-000000095se-2RH0;
	Mon, 14 Dec 2026 22:53:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D0B760BFB;
	Mon, 14 Dec 2026 22:53:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636011F01566;
	Mon, 14 Dec 2026 22:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288797;
	bh=kIjvR1X/gNViSLeMHSP9uj2IV2oCq09c7gPo6NeTzxw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZpCgzuPbTTIO+dMQh4aOrigocDH5iN/APs4HmppZpKRbNvR9PNg1741QkhA0ja8EK
	 7fAIyBqbjawQSQPutdYzH7mhEioPbRqAZRyVBivpUNYmk7DRingyUovCsRXMgZGdan
	 m1SVkVUyDP0eL3GYCNcYLMurSXLMC6tYtJoELSa9odB/w95A7KJex76fiuvM/9PLnv
	 Iu8ogrfrZLqSgp2QxqTQwxIO9HhXHUBgWj5nmnXf6ZpXVW8yIpimuqxKt7KMRbcYh4
	 KwSXH3PG8Wy354e930Ep4Z/X4DLj86m4MF8JdBFt4TR6ROSfXsn3uKZeScZ4pWD8MP
	 vXsZOfCtZ5Lyw==
From: Srinivas Kandagatla <srini@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Anatolij Gustschin <agust@denx.de>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Carlo Caione <carlo@endlessm.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
 Dan Carpenter <error27@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Etienne Carriere <etienne.carriere@linaro.org>, 
 Freeman Liu <freeman.liu@spreadtrum.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Joy Chakraborty <joychakr@google.com>, 
 Kevin Hilman <khilman@baylibre.com>, linux-amlogic@lists.infradead.org, 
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
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
Subject: Re: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by
 Sashiko
Message-Id: <179728879220.421093.3878366255626818055.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 22:53:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 13:46:20 +0000, Lee Jones wrote:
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
> [...]

Applied, thanks!

[1/9] nvmem: meson-efuse: Reject negative or zero SMC size in meson_efuse_probe()
      commit: 2acc090dad0e350b6c4af0f432f812939d05ad26
[2/9] nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
      commit: 2bdbc3500fe96789eb9360b9738a71cde00dc5ab
[3/9] nvmem: sprd: Avoid out-of-bounds read on partial writes in sprd_efuse_raw_prog()
      commit: 708608d43ebb06311e7f72e5e52e1986b3d263c5
[4/9] nvmem: core: Handle multi-byte bit offsets in nvmem_cell_prepare_write_buffer()
      commit: 135bc3e339c9d82acd5ec657c60bf94eba6bdc06
[5/9] nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
      commit: faecf6833113be7e513b42c0283b1914bbd4c7aa
[6/9] nvmem: eeprom_93xx46: Hold device lock across erase/write enable sequences
      commit: 03b12f9cc2b5f952dba0a9cabe80674858da6e27
[7/9] nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
      commit: 2a5fc36b55ee02795534fbbd9451abbc1cb1d4bc
[8/9] nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
      commit: 95b8bfa5001288da1eb52ddf689a00ea4fa05677
[9/9] nvmem: stm32: Avoid OP-TEE session leak on unaligned writes
      commit: 63b268a54b726430b613a61fd1582d8b20edfe3d

Best regards,
-- 
Srinivas Kandagatla <srini@kernel.org>


