Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD901606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t4f7fMmO;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CJvXUbEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=; b=t4f7fMmOfQCbZH+0QAr2ZHIT+K
	Ee6DULTmctwsVd0N08bCHgBSTJFGX4hg4GqK1TRY5IyjaZzB7rAKxulMrY5ijBh396wFMdz5sT5op
	nxntDq4y5L22XAzSw9CPGEr/XMrefE2nfwwrneqQVX5rwoN/XHwg4pmMuAIOfw9IcvbSf0wpLrbov
	FkjA5eYOb/lu69KFMHOCnpx1wI8wUxfgvFyJJk0MAoYI6BpNLM+ylAAeyfRjLmnqwbLYxYh5na7NA
	VVTYGJj8kVS5rtcmz75w6FErfMJTpLREmR6mCKrk+/0ldt05l52k/3siVls1NMXfWcY3YYttWSONb
	Oonk970A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCo-0000000BjkK-1ajY;
	Tue, 15 Dec 2026 22:41:10 +0000
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCa-0000000BjU2-2I48
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:59 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1383723dfddso1423124c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374455; x=1797979255; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
        b=CJvXUbEhYON4IOueRNU1f0SlcaGZQskqcZ1geVKONBQhz6KGgKKjaVH7nMW4WdF68E
         7e3K2VPsEk1j6DFigoiIWUURFDTfKJJo5bRpl4m3cU2CU9bZTS0w3AzEHcv7yZTACV6x
         rLnPT+mZ4BY67+y5KVrSKRsIkg72NBLguiYMRn9am6a3ev91TtkR3UGRQmugZPoBPMGa
         jrBLizjlYwscHz/EvUYLIGQw3/V7lUfsJTQaqIE0F9khAnx8+T++GeU3MVWF7t3ljZD/
         jzAzOgt8snxqJisGVS9cMy8DqY3mpheRDUM9NYjlcXtxMzUCDCotTuitmBOt46/NeuI/
         HChQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374455; x=1797979255;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
        b=Y0U6X28tDOt/3jU7ckOAGN/tz+4AYrViWIYV/0ucVs4GZQIJ4E1MuBnC4wDSZuonWl
         Fu8Do+q+P5igZAjNivLVkd9bfcDkDeTyAv+7mCh3NC9VsjWJYPDbidolN8VeFoqs67Nt
         HAgwLsMWvLcRUwUld+rIWIVxA1Pw6br3h+LozLC9gC2ybKduC+eJHenr1Z+ACdDwxR72
         NBkBPYsktf8EfOLesXkyyr3z1ZHJuFEEnB00x8mQ+dKRrmNLPJhJQlFQJy32lg62CtSs
         51RGC8cfQO/mSlx+TicrGqD3hmYBZRhYBe7rg9tOLLT/QtCIlDFKINNyJDBPRLA4zUQr
         0MXw==
X-Forwarded-Encrypted: i=1; AL+hErG534RTciKR618oUUkRzg4/IrJ5lNMMpfzOLaeJO8Rm+VObiR03MaUYh5ewwqokXxLJS9OgxvcLhSxAZ0rPiUkK@lists.infradead.org
X-Gm-Message-State: AB4q+uFtqzJa4M5Li5hOxiXNFsYJy8CdDrVe92JN4jX7yVShmvRF1PI9
	1/wlqwnueUDv56fB+0M82winxkEzi2vbok/MfsAdW2yIXgtt17XwSjTI//6N1YvUSeDYOQ1DftQ
	64Wxlb6jdrg==
X-Received: from dlgt2-n2.prod.google.com ([2002:a05:701a:cbc2:20b0:1b6:1b93:182a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cb88:20b0:1b7:732f:f18
 with SMTP id a92af1059eb24-1b8ebfe4908mr214978c88.11.1797374454683; Tue, 15
 Dec 2026 14:40:54 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:51 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224051.2181247-1-irogers@google.com>
Subject: [PATCH] ASoC: rockchip: rk3288-hdmi-analog: Set .owner = THIS_MODULE
 in snd_soc_card
From: Ian Rogers <irogers@google.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Romain Perier <romain.perier@collabora.com>, linux-sound@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144056_644774_B1AC47AB 
X-CRM114-Status: GOOD (  11.95  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-28.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

snd_soc_bind_card() passes card->owner to snd_card_new(), which
triggers WARN_ON(IS_MODULE(CONFIG_SND) && !module) and stores NULL in
card->module. Subsequent control and PCM open paths call
try_module_get(card->module), failing to pin the modular machine driver
while audio devices are open.

Set .owner = THIS_MODULE in snd_soc_card_rk to match the other Rockchip
ASoC machine drivers.

Fixes: eaae2ea73593 ("ASoC: rockchip: Add machine driver for RK3288 boards that use analog/HDMI")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 sound/soc/rockchip/rk3288_hdmi_analog.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rk3288_hdmi_analog.c b/sound/soc/rockchip/rk3288_hdmi_analog.c
index c6b0218a6b6a..036bb958acd2 100644
--- a/sound/soc/rockchip/rk3288_hdmi_analog.c
+++ b/sound/soc/rockchip/rk3288_hdmi_analog.c
@@ -155,6 +155,7 @@ static struct snd_soc_dai_link rk_dailink = {
 
 static struct snd_soc_card snd_soc_card_rk = {
 	.name = "ROCKCHIP-I2S",
+	.owner = THIS_MODULE,
 	.dai_link = &rk_dailink,
 	.num_links = 1,
 	.num_aux_devs = 0,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


