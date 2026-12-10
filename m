Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DFB606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iRURBM7i;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+DvEZwL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=86Zq1t0nZc6d+SvM6bZ1y6VpjVrKQffNVxyy8mcTcgs=; b=iRURBM7ilsM/uc7BBYUbYyeftl
	qqKyKiidT9EkZggRdfOcm7eFqjYiLwENgyM/xwBLSqjk8gTRVTO/GyL1DDKos2UknwgtuJoV5Bqa+
	TuSHbV5/hE/A99tnApTD9uMXwSCj4Nn4XBQzHDWLgpJV0yYtoLFRATRDyWFqe29WYRN2ScpKQvWGo
	WcI8C+3ZtJWtb9yBlKYwpVI/BFt0fp1jEx/eGOxsplsby5R1Vc94H30k4Z31wJ8IzxXlXKbZcjBki
	M1jQqKXj6xdgEx7z8qMiuC0JtsHKOCBSp+eInBU44C07S6FcR9yhDW76geNm2NqlKREg0nU3tzn6h
	uEvQy68w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeUX-0000000FHsN-2trd;
	Thu, 10 Dec 2026 13:47:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeUW-0000000FHrv-2RRP;
	Thu, 10 Dec 2026 13:47:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 55A5E41336;
	Thu, 10 Dec 2026 13:47:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA491F0092B;
	Thu, 10 Dec 2026 13:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910444;
	bh=86Zq1t0nZc6d+SvM6bZ1y6VpjVrKQffNVxyy8mcTcgs=;
	h=From:To:Cc:Subject:Date;
	b=g+DvEZwLN2YYGJ/Y3Gj5sIbaRlqyk3r7inNaKM3bZVKEf9SGdH3z8qq1ib64EOTrQ
	 KsAUiouzRZu7APY99f1KiPRQHy68nIxRvn9r/SrwEEuHxfzIQ6eGlbuJuD24ERlLiw
	 B4BO44mkG1xT0HdL90D4fQhHqF8XGjob2qmy5qKebRyzsCeYAwjJc9ZulXHw8pEvvE
	 O6pVYRGQE2c4CcNsWPepNj1vxzBTdn8P1O/U1uaOAjNj4dXyxAZ6S/DGm9mwpCZMe5
	 n+u3KO68/GgcQ5pli3SqsWl2Q+UtxufFasqeOEwop3NNirchkfD5XlLeT+jmIeroOm
	 sKo9Pt27GJ40Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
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
	Randy Dunlap <rdunlap@infradead.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH v2 0/9] nvmem: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 13:46:20 +0000
Message-ID: <20261210134717.2443039-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses nine Critical and High severity reports across
nvmem core and provider drivers, rebased onto linux-next (which carries
the clean char-misc-next nvmem tree).  The fixes cover Amlogic Meson
SMC size and short-transfer validation, nvmem sysfs attr read
underflow, Spreadtrum partial-write OOB reads, multi-byte bit offset
and word-aligned cell writes in nvmem core, 93xx46 alignment, locking,
and DMA-safe command buffers, and STM32 OP-TEE session teardown.

v1 => v2:
 - Drop v1 patch 05/10 (wp_gpio release) which is already covered
   upstream, as pointed out by Bartosz Golaszewski
 - Collect Reviewed-by tags from Bartosz Golaszewski (patch 2), Baolin
   Wang (patch 3), and Patrick Delaunay (patch 9)
 - Rework patch 4 (nvmem core) to validate cell geometry and perform
   word-aligned cell->raw_len read-modify-write in both
   nvmem_cell_prepare_write_buffer() and __nvmem_cell_entry_write()
 - Tighten patch 8 (meson-efuse) to reject any return count different
   from the requested byte length and update the commit message
 - Rebase onto linux-next

Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Anatolij Gustschin <agust@denx.de>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Carlo Caione <carlo@endlessm.com>
Cc: Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>
Cc: Etienne Carriere <etienne.carriere@linaro.org>
Cc: Freeman Liu <freeman.liu@spreadtrum.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joy Chakraborty <joychakr@google.com>
Cc: Kevin Hilman <khilman@baylibre.com>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Orson Zhai <orsonzhai@gmail.com>
Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Srinivas Kandagatla <srini@kernel.org>

Lee Jones (9):
  nvmem: meson-efuse: Reject negative or zero SMC size in
    meson_efuse_probe()
  nvmem: core: Prevent integer underflow in nvmem_cell_attr_read()
  nvmem: sprd: Avoid out-of-bounds read on partial writes in
    sprd_efuse_raw_prog()
  nvmem: core: Handle multi-byte bit offsets in
    nvmem_cell_prepare_write_buffer()
  nvmem: eeprom_93xx46: Reject unaligned writes on 16-bit devices
  nvmem: eeprom_93xx46: Hold device lock across erase/write enable
    sequences
  nvmem: eeprom_93xx46: Use DMA-safe command buffer for SPI transfers
  nvmem: meson-efuse: Detect short reads and writes from Secure Monitor
  nvmem: stm32: Avoid OP-TEE session leak on unaligned writes

 drivers/nvmem/core.c                | 72 ++++++++++++++++--------
 drivers/nvmem/eeprom_93xx46.c       | 85 +++++++++++++++--------------
 drivers/nvmem/meson-efuse.c         | 17 ++++--
 drivers/nvmem/sprd-efuse.c          | 13 ++++-
 drivers/nvmem/stm32-bsec-optee-ta.c |  8 +--
 5 files changed, 120 insertions(+), 75 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


