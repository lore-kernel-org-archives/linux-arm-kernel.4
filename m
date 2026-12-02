Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E88606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 03:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=itIe9YWr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOe1QPGV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TNhzfz6El9lGBdCU9kzS05JDijAhGU5Sz/wWO0u7ehU=; b=itIe9YWrtegtqZ
	1xxuNTUBO8iOr3toAEuKB3lnkus+LnhkRJEaTnqr/QPDcUShjGW4tUXNDn3VSwsEyOU7gSQs3UBAW
	CG6GeovQandAPpS1Njcihfc8bNx7EhqqR846NEHKIdqHULTpMpP+2xLlMgvEi1K4JVtK4SvgNkfMr
	S+/ZXMjlh08nLrA6mDiWCi+yWk4SWqlJ0osx2FSGaDAY72KEHuRVZVUmUbc6oUSINqYpBWTm/db5R
	i3GwthAEVGY5KgH4dJ2LueXetFiEdZm3Xnmfoq773zoyZYnfVoTCUzFmM/X41YydBQ9N0PkdZ1cvx
	rP4XLgqrQeixauzwsSDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaqk-0000000A4fk-0DIq;
	Wed, 02 Dec 2026 03:17:42 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaqh-0000000A4d1-0MqB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 03:17:40 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so103258835e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 19:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181457; x=1796786257; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNhzfz6El9lGBdCU9kzS05JDijAhGU5Sz/wWO0u7ehU=;
        b=LOe1QPGVkSaqebBsdy2gLRmAW7xkvIrQCjxrOv2ugFPG/iqESo7hNjPi42hPU9IvsC
         +d0CF8cUInjXxXRLQfpF2gxSi28MK/kVkwMGzGGrdpVcDd3ab+Coe1ov657SPsjWruBR
         0Q7NtZYD3QQb48HgEkj+1yPfw1QVF53e1/U2qhoTJpX1xpjQxuJM+s4fUmJhu/EhDmjx
         cmWq8OhwFw9gekn1iB5RFCKeuKfxBN7gOPej9WPgzYUNp0il51lwfKmIGafqguH4y7hC
         CRBRW92S3wW/OCDLPGxuxmByCv7Dn8Vh7WvsmIs1a0lJukUdZdcc3myqgUf+VJG0ibMC
         QGEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181457; x=1796786257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TNhzfz6El9lGBdCU9kzS05JDijAhGU5Sz/wWO0u7ehU=;
        b=CXDOzo98S8D9VCMMwfnMElcZs3fLjVxFgQQmwashtX67la6nUIuI/hmcQF8+6g4rJ6
         IoiwpFNL3qKUQ152ROaYB3FY6Pq2Qcqm8p01EArjWekrs7MlUFGhFmJ1QXiYoG1QsQD2
         FwtBwP3W562iB6XQmWzNPNTjP/MkyNIvtVUAhM9XbV4EGdPcaycJLomhfwg1UUp9KIIk
         tIeaNb3Pk5e0iDbuswLiMVczOc90FmI7+f9iwFmLuHKywPSXh7QfRrXuCxC55I6bd+Pe
         e7a7umoFgp1q00eakYgDcb+c9UcRsoJlWV2BrrSZ0B9MP++thQlxZLxXqvqqBwkMH321
         PSQw==
X-Forwarded-Encrypted: i=1; AL+hErH9sfabn7CpGU8iCx1yL4yc0SAy0JjwaEEXi6uXIExOY97rhHfrPWEclFwljo4WOKvpS1gGc/weeXgIx2d8ey73@lists.infradead.org
X-Gm-Message-State: APuU4Z/vwRAuHnRdH6IDw8UutCgL2g1w97mzZjL/EplogJ5FxbTFR0e2
	UclyeZgHARCwafuJa68hJ2GAEX6UeHb6PenTHKOKyTpQ7VBJWJydWJRe9XgvFp+e0zCJL9pl
X-Gm-Gg: AZFdTZfi9I1omYLR3DKw4fEfJWFPWxeVHl8nJrpF7PExoPr0655156aRJsk3pFENmIA
	97lYrF5K4nuqmOVkm/mdSt8Vc9UuAl1ZIqFvG9BfBi9geTsEsy9h3JF28mqwMQJwscHysEBK6d9
	1zHNJDGPMt3+QaWRtcICkSnyYQrGyfeO9KlCdLFaX0baVSmW2oCTXhrqQ5oM7lkqErlu88NO5Fo
	ws7IfpISkgDl0bEb60mcMxSI6tE+SEh+Or8w6u3zqbDqW3cSPCE7Rc4fGc731xuNlLUKBKAZymn
	M9k48+XaTUd0eUUcll2kV1D60tIGL9+TOq4fFDSkeayVUtA6sBaJdj6q5Vme+tzrvGXDfuZ8Cf6
	HMcdbRTUpg3SyDdor0cURPzG5doVbRS/NbDS8Gc4Uka6qsFHdge2Zg9I4+xzjXximn4BHOkB0zH
	hk53O2JEnouvhnVT4rVONpBdWHDGqHPrxwQJABiHYXLUtchYVrVUnpcLVfeVZSDbFxp4J3cFDEj
	/KAZTr7MBNpIz07ppnYfSxmYx8i+oT2ouJS2wrdIsu7krat/F5XT3755PMqb/7BBEiu224qy4ve
	ig4zbGHJ3UI6esbcTe6hBTld/AXTzH3TPJQ13A==
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bb88807c0fmr777470425e9.6.1796181457401;
        Tue, 01 Dec 2026 19:17:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1050648415e9.10.2026.12.01.19.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:36 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Olivier Moysan <olivier.moysan@foss.st.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Clemens Ladisch <clemens@ladisch.de>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 1/3] ALSA: Handle run-time PAGE_SIZE in PCM hardware tables and #if checks
Date: Wed,  2 Dec 2026 03:17:27 +0000
Message-ID: <20261202031733.1704898-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031733.1704898-1-ericcurtin17@gmail.com>
References: <20261202031733.1704898-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_191739_196775_A86543CC 
X-CRM114-Status: GOOD (  21.50  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in #if, in static const initialisers, or
to initialise module parameter defaults.

- seq_midi: define output_buffer_size and input_buffer_size with
  DEFINE_GLOBAL_PAGE_SIZE_VAR(), so the module parameters default to the
  run-time page size.
- Define the static snd_pcm_hardware tables in riptide, bcm63xx,
  rt5677-spi, sprd, stm32 i2s, sai and spdifrx and adfsdm, and the
  snd_dmaengine_pcm_config in stm32_i2s, with
  DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST().
- echoaudio: test PAGE_SIZE_MIN in the page size #if.
- emu10k1 and trident: select the fixed-page-size fast paths only if
  PAGE_SIZE_MIN and PAGE_SIZE_MAX both match the hardware page size.
- ua101: use PAGE_SIZE_MIN in MAX_MEMORY_BUFFERS, since the smallest
  page needs the most buffers.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 sound/core/seq/seq_midi.c            |  4 ++--
 sound/pci/echoaudio/echoaudio_dsp.c  |  2 +-
 sound/pci/emu10k1/memory.c           |  3 ++-
 sound/pci/riptide/riptide.c          | 10 ++++++----
 sound/pci/trident/trident_memory.c   |  4 ++--
 sound/soc/bcm/bcm63xx-pcm-whistler.c |  5 +++--
 sound/soc/codecs/rt5677-spi.c        |  5 +++--
 sound/soc/sprd/sprd-pcm-dma.c        |  5 +++--
 sound/soc/stm/stm32_adfsdm.c         |  5 +++--
 sound/soc/stm/stm32_i2s.c            | 10 ++++++----
 sound/soc/stm/stm32_sai_sub.c        | 10 ++++++----
 sound/soc/stm/stm32_spdifrx.c        |  5 +++--
 sound/usb/misc/ua101.c               |  2 +-
 13 files changed, 41 insertions(+), 29 deletions(-)

diff --git a/sound/core/seq/seq_midi.c b/sound/core/seq/seq_midi.c
index a16a5debf339..7e03e55392d6 100644
--- a/sound/core/seq/seq_midi.c
+++ b/sound/core/seq/seq_midi.c
@@ -29,10 +29,10 @@ Possible options for midisynth module:
 MODULE_AUTHOR("Frank van de Pol <fvdpol@coil.demon.nl>, Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("Advanced Linux Sound Architecture sequencer MIDI synth.");
 MODULE_LICENSE("GPL");
-static int output_buffer_size = PAGE_SIZE;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(int, output_buffer_size, PAGE_SIZE);
 module_param(output_buffer_size, int, 0644);
 MODULE_PARM_DESC(output_buffer_size, "Output buffer size in bytes.");
-static int input_buffer_size = PAGE_SIZE;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR(int, input_buffer_size, PAGE_SIZE);
 module_param(input_buffer_size, int, 0644);
 MODULE_PARM_DESC(input_buffer_size, "Input buffer size in bytes.");
 
diff --git a/sound/pci/echoaudio/echoaudio_dsp.c b/sound/pci/echoaudio/echoaudio_dsp.c
index 4dd494508c9b..4ccf4e7de564 100644
--- a/sound/pci/echoaudio/echoaudio_dsp.c
+++ b/sound/pci/echoaudio/echoaudio_dsp.c
@@ -13,7 +13,7 @@
 
 ****************************************************************************/
 
-#if PAGE_SIZE < 4096
+#if PAGE_SIZE_MIN < 4096
 #error PAGE_SIZE is < 4k
 #endif
 
diff --git a/sound/pci/emu10k1/memory.c b/sound/pci/emu10k1/memory.c
index be889a4ccf9a..37b2053aad5f 100644
--- a/sound/pci/emu10k1/memory.c
+++ b/sound/pci/emu10k1/memory.c
@@ -32,7 +32,8 @@
 /* get offset address from aligned page */
 #define aligned_page_offset(page)	((page) << PAGE_SHIFT)
 
-#if PAGE_SIZE == EMUPAGESIZE && !IS_ENABLED(CONFIG_DYNAMIC_DEBUG)
+#if PAGE_SIZE_MIN == EMUPAGESIZE && PAGE_SIZE_MAX == EMUPAGESIZE && \
+    !IS_ENABLED(CONFIG_DYNAMIC_DEBUG)
 /* fill PTB entrie(s) corresponding to page with addr */
 #define set_ptb_entry(emu,page,addr)	__set_ptb_entry(emu,page,addr)
 /* fill PTB entrie(s) corresponding to page with silence pointer */
diff --git a/sound/pci/riptide/riptide.c b/sound/pci/riptide/riptide.c
index 0d9110558ce4..aa10b70d789c 100644
--- a/sound/pci/riptide/riptide.c
+++ b/sound/pci/riptide/riptide.c
@@ -1301,7 +1301,8 @@ static int riptide_reset(struct cmdif *cif, struct snd_riptide *chip)
 	return 0;
 }
 
-static const struct snd_pcm_hardware snd_riptide_playback = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					snd_riptide_playback, {
 	.info = (SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_MMAP_VALID),
@@ -1319,8 +1320,9 @@ static const struct snd_pcm_hardware snd_riptide_playback = {
 	.periods_min = 2,
 	.periods_max = 64,
 	.fifo_size = 0,
-};
-static const struct snd_pcm_hardware snd_riptide_capture = {
+});
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					snd_riptide_capture, {
 	.info = (SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_MMAP_VALID),
@@ -1338,7 +1340,7 @@ static const struct snd_pcm_hardware snd_riptide_capture = {
 	.periods_min = 2,
 	.periods_max = 64,
 	.fifo_size = 0,
-};
+});
 
 static snd_pcm_uframes_t snd_riptide_pointer(struct snd_pcm_substream
 					     *substream)
diff --git a/sound/pci/trident/trident_memory.c b/sound/pci/trident/trident_memory.c
index 4ed0e7d68322..9460e9471e74 100644
--- a/sound/pci/trident/trident_memory.c
+++ b/sound/pci/trident/trident_memory.c
@@ -24,7 +24,7 @@
 #define __tlb_to_addr(trident,page) \
 	(dma_addr_t)le32_to_cpu((trident->tlb.entries[page]) & ~(SNDRV_TRIDENT_PAGE_SIZE - 1))
 
-#if PAGE_SIZE == 4096
+#if PAGE_SIZE_MIN == 4096 && PAGE_SIZE_MAX == 4096
 /* page size == SNDRV_TRIDENT_PAGE_SIZE */
 #define ALIGN_PAGE_SIZE		PAGE_SIZE	/* minimum page size for allocation */
 #define MAX_ALIGN_PAGES		SNDRV_TRIDENT_MAX_PAGES	/* maximum aligned pages */
@@ -39,7 +39,7 @@
 /* get PCI physical address from aligned page */
 #define page_to_addr(trident,page)	__tlb_to_addr(trident, page)
 
-#elif PAGE_SIZE == 8192
+#elif PAGE_SIZE_MIN == 8192 && PAGE_SIZE_MAX == 8192
 /* page size == SNDRV_TRIDENT_PAGE_SIZE x 2*/
 #define ALIGN_PAGE_SIZE		PAGE_SIZE
 #define MAX_ALIGN_PAGES		(SNDRV_TRIDENT_MAX_PAGES / 2)
diff --git a/sound/soc/bcm/bcm63xx-pcm-whistler.c b/sound/soc/bcm/bcm63xx-pcm-whistler.c
index a40f6bed69c6..94dcf2bf0402 100644
--- a/sound/soc/bcm/bcm63xx-pcm-whistler.c
+++ b/sound/soc/bcm/bcm63xx-pcm-whistler.c
@@ -27,7 +27,8 @@ struct bcm63xx_runtime_data {
 	dma_addr_t dma_addr_next;
 };
 
-static const struct snd_pcm_hardware bcm63xx_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					bcm63xx_pcm_hardware, {
 	.info = SNDRV_PCM_INFO_MMAP |
 		SNDRV_PCM_INFO_MMAP_VALID |
 		SNDRV_PCM_INFO_INTERLEAVED |
@@ -39,7 +40,7 @@ static const struct snd_pcm_hardware bcm63xx_pcm_hardware = {
 	.periods_max = PAGE_SIZE/sizeof(struct i2s_dma_desc),
 	.buffer_bytes_max = 128 * 1024,
 	.fifo_size = 32,
-};
+});
 
 static int bcm63xx_pcm_hw_params(struct snd_soc_component *component,
 				 struct snd_pcm_substream *substream,
diff --git a/sound/soc/codecs/rt5677-spi.c b/sound/soc/codecs/rt5677-spi.c
index 0b2166082437..ebeab9ef6104 100644
--- a/sound/soc/codecs/rt5677-spi.c
+++ b/sound/soc/codecs/rt5677-spi.c
@@ -72,7 +72,8 @@ struct rt5677_dsp {
 	bool new_hotword;	/* a new hotword is fired */
 };
 
-static const struct snd_pcm_hardware rt5677_spi_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					rt5677_spi_pcm_hardware, {
 	.info			= SNDRV_PCM_INFO_MMAP |
 				  SNDRV_PCM_INFO_MMAP_VALID |
 				  SNDRV_PCM_INFO_INTERLEAVED,
@@ -84,7 +85,7 @@ static const struct snd_pcm_hardware rt5677_spi_pcm_hardware = {
 	.channels_min		= 1,
 	.channels_max		= 1,
 	.buffer_bytes_max	= RT5677_BUF_BYTES_TOTAL,
-};
+});
 
 static struct snd_soc_dai_driver rt5677_spi_dai = {
 	/* The DAI name "rt5677-dsp-cpu-dai" is not used. The actual DAI name
diff --git a/sound/soc/sprd/sprd-pcm-dma.c b/sound/soc/sprd/sprd-pcm-dma.c
index 9bc1fe956c89..e8164d312689 100644
--- a/sound/soc/sprd/sprd-pcm-dma.c
+++ b/sound/soc/sprd/sprd-pcm-dma.c
@@ -34,7 +34,8 @@ struct sprd_pcm_dma_private {
 	int dma_addr_offset;
 };
 
-static const struct snd_pcm_hardware sprd_pcm_hardware = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					sprd_pcm_hardware, {
 	.info = SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_MMAP_VALID |
 		SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_PAUSE |
 		SNDRV_PCM_INFO_RESUME | SNDRV_PCM_INFO_NO_PERIOD_WAKEUP,
@@ -44,7 +45,7 @@ static const struct snd_pcm_hardware sprd_pcm_hardware = {
 	.periods_min = 1,
 	.periods_max = PAGE_SIZE / SPRD_PCM_DMA_LINKLIST_SIZE,
 	.buffer_bytes_max = 64 * 1024,
-};
+});
 
 static int sprd_pcm_open(struct snd_soc_component *component,
 			 struct snd_pcm_substream *substream)
diff --git a/sound/soc/stm/stm32_adfsdm.c b/sound/soc/stm/stm32_adfsdm.c
index a9917475e969..442f226542b9 100644
--- a/sound/soc/stm/stm32_adfsdm.c
+++ b/sound/soc/stm/stm32_adfsdm.c
@@ -42,7 +42,8 @@ struct stm32_adfsdm_priv {
 	struct mutex lock; /* protect against race condition on iio state */
 };
 
-static const struct snd_pcm_hardware stm32_adfsdm_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					 stm32_adfsdm_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		SNDRV_PCM_INFO_MMAP | SNDRV_PCM_INFO_PAUSE,
 	.formats = SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S32_LE,
@@ -55,7 +56,7 @@ static const struct snd_pcm_hardware stm32_adfsdm_pcm_hw = {
 
 	.period_bytes_max = DFSDM_MAX_PERIOD_SIZE,
 	.buffer_bytes_max = DFSDM_MAX_PERIODS * DFSDM_MAX_PERIOD_SIZE
-};
+});
 
 static void stm32_adfsdm_shutdown(struct snd_pcm_substream *substream,
 				  struct snd_soc_dai *dai)
diff --git a/sound/soc/stm/stm32_i2s.c b/sound/soc/stm/stm32_i2s.c
index 79465be82cb8..41fdb9fcd1b4 100644
--- a/sound/soc/stm/stm32_i2s.c
+++ b/sound/soc/stm/stm32_i2s.c
@@ -1111,20 +1111,22 @@ static const struct snd_soc_dai_ops stm32_i2s_pcm_dai_ops = {
 	.num_auto_selectable_formats	= 1,
 };
 
-static const struct snd_pcm_hardware stm32_i2s_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_i2s_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_MMAP,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024,
 	.period_bytes_max = 4 * PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
-static const struct snd_dmaengine_pcm_config stm32_i2s_pcm_config = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_dmaengine_pcm_config,
+					stm32_i2s_pcm_config, {
 	.pcm_hardware	= &stm32_i2s_pcm_hw,
 	.prepare_slave_config = snd_dmaengine_pcm_prepare_slave_config,
 	.prealloc_buffer_size = PAGE_SIZE * 8,
-};
+});
 
 static const struct snd_soc_component_driver stm32_i2s_component = {
 	.name = "stm32-i2s",
diff --git a/sound/soc/stm/stm32_sai_sub.c b/sound/soc/stm/stm32_sai_sub.c
index 5d88507b4d0f..0f34f27041cb 100644
--- a/sound/soc/stm/stm32_sai_sub.c
+++ b/sound/soc/stm/stm32_sai_sub.c
@@ -1433,23 +1433,25 @@ static int stm32_sai_pcm_process_spdif(struct snd_pcm_substream *substream,
 }
 
 /* No support of mmap in S/PDIF mode */
-static const struct snd_pcm_hardware stm32_sai_pcm_hw_spdif = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_sai_pcm_hw_spdif, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024,
 	.period_bytes_max = PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
-static const struct snd_pcm_hardware stm32_sai_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_sai_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_MMAP,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024, /* 5ms at 48kHz */
 	.period_bytes_max = PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
 static struct snd_soc_dai_driver stm32_sai_playback_dai = {
 		.id = 1, /* avoid call to fmt_single_name() */
diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index a743bf06fa54..8ee6bfb46d97 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -864,14 +864,15 @@ static struct snd_soc_dai_driver stm32_spdifrx_dai[] = {
 	}
 };
 
-static const struct snd_pcm_hardware stm32_spdifrx_pcm_hw = {
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(struct snd_pcm_hardware,
+					stm32_spdifrx_pcm_hw, {
 	.info = SNDRV_PCM_INFO_INTERLEAVED | SNDRV_PCM_INFO_MMAP,
 	.buffer_bytes_max = 8 * PAGE_SIZE,
 	.period_bytes_min = 1024,
 	.period_bytes_max = 4 * PAGE_SIZE,
 	.periods_min = 2,
 	.periods_max = 8,
-};
+});
 
 static const struct snd_soc_component_driver stm32_spdifrx_component = {
 	.name = "stm32-spdifrx",
diff --git a/sound/usb/misc/ua101.c b/sound/usb/misc/ua101.c
index bd8e0ed0ba5d..56eb1881d0bb 100644
--- a/sound/usb/misc/ua101.c
+++ b/sound/usb/misc/ua101.c
@@ -37,7 +37,7 @@ MODULE_LICENSE("GPL v2");
 
 #define MAX_PACKET_SIZE		672 /* hardware specific */
 #define MAX_MEMORY_BUFFERS	DIV_ROUND_UP(MAX_QUEUE_LENGTH, \
-					     PAGE_SIZE / MAX_PACKET_SIZE)
+					     PAGE_SIZE_MIN / MAX_PACKET_SIZE)
 
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;

