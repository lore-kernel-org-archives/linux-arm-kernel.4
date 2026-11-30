Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F68606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2No1KhaA;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jv360HAD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E/n9xGCGUGk8UhxLkiQoWLYvf+k3wmIrA/iECmANpZE=; b=2No1KhaA+HISnQ6ZMGaW/JvCGV
	paoCQu3qfFIPrBszU5clJ/Dn7deB4sT+xOosgXPxKOT499AlbLVsvA0z1l5JwWRjuq02q7mrjcn1n
	Lyvsf0xJiKla7mb+M4VEFzvS1NFnnDJiEhigsuhee6Y+5KN5nMEw4TCIkuMTq1tb5Y+xWCTZ5ndjx
	bmYRohexieM53eaE3Xu6wQ2BryFDZk1smd5q87CElwnhfkkYanpW04zY8iF57sZirT0VbrLgC6QqB
	j1cvJNoEXQ4V3+tAx4RZJ8LSgLkMSBfO0uxgCyJ4TgSdz8dPyACTV91L+60BTp+6mTj1q1BHWL7U8
	pcfn9hbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuuj-00000003QcB-2bBm;
	Mon, 30 Nov 2026 06:31:01 +0000
Received: from out203-205-221-231.mail.qq.com ([203.205.221.231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuuf-00000003QbB-3uz4
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:31:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796020248; bh=E/n9xGCGUGk8UhxLkiQoWLYvf+k3wmIrA/iECmANpZE=;
	h=From:To:Cc:Subject:Date;
	b=jv360HADkDpNE0AlxquOdNSSLr8q7DKN2+yMWwsgWOF7lQmHWwCGrOwvcKXtpEEeR
	 zUetwYSM7aJh8KQIbq2MKgengtaGVif1aU9f1y6MbX0EDRodXW6AFFuFDydgOYzRVh
	 c4G/RMf8zreehQFd1B0QGeTXhVMdiqSFMynPWtvo=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 7AC8FEAC; Mon, 30 Nov 2026 14:30:44 +0800
X-QQ-mid: xmsmtpt1796020244tmy8bd4dl
Message-ID: <tencent_55867AD52D9B24FAAC80724D9756142A8506@qq.com>
X-QQ-XMAILINFO: MeukCuWaRbQllprsC+r45/ThaO+C1AdkazR8kJyfpvEc4AFaJnwgIQw5jPGtIG
	 it5hXHCdVtZXGDa+H+jBr0DfQJaqJxDCI8kytgPrAvgbixcLxUBIAzKfRxDZm3VWBsWIDvIdRr9V
	 Xil2sr3pPzNmYBd+G105ksxot705Tn0CHja0AweaerL3NIfm5haOD99LfuLu1cCJV7mOhhnvL9dn
	 YkWwLWNZS/2vmcpnSJ5ZImaI3uWXqSu9s1XDI2USFXCjTe5bHo39PEyaA+rK5+CBSfFmvtGy7/eA
	 zccKDWj4lgfkwX35IaPaAAt/yAS0Qts9J+PC8TVHd7RwY17fZ1H8suKDp5fV80DjDtSuqRxovA1O
	 LQOAPCo9KniqRgk5r9CB18AAXOP5GnfY9Cl+bKsCafpfjYXwtYCddVGlKV0WQUM24WQDMwhle1Ue
	 InnXR1+0SmL1bQ9AtE80h8PrLB0+R8YvyaTXlfxt/5M3lz+MKHJl5+ttQnoX8AxqevKVuG2HYEXg
	 bw2NTT+EY2Rb4TGJy129Rd0AwS8qT7/YLUnJ79VpyydSnwE1QYbROWknsQDawrbrFb1nvPWNtiUG
	 RNw4CYhjG8xrLMev6VFEdIrbteDWrnXothxnCaQ4svEFka/zFM9nSeNfF0XIiQkXHmmKAupPksN9
	 mwCXdkD21RIW3eFoviEKhSNFOy2Og2GQLE6LpubPGVAMmeUsiuEJDNwc85il0Q/lW2hUhAZ5C0gF
	 +rH86EPqCrBZuMPO6jRq6dylb+mJfpBnkYMn5HSECHpH4DBkh60E6/+yjGhXXv9AplT1E/WeJev2
	 LONfvDZWjA3kFdm4Q7mFcywaIn/8phHmpt2Qt/FFxj6oTC8XHH3HUru9a+IauFPRVZLIgG1xmBcp
	 p9zkiHEx5RfgRBNPtRUEOxrv556biNfR38dpgcIKtZ5mjE2rDaYv6U4wsFlRBbCMAAYx1kwHx6Ov
	 TSyRAYYsR74iCT6qQZ6NsaovgQXAScGjUSnxGlJDfqKaAPQqGgU8en3PuLd8IJc7Vi+/1cvxDpD+
	 txRuz2KsZYeP62ey8n
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Yuwei Chen <2522445001@qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Garlic Tseng <garlic.tseng@mediatek.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: mediatek: mt2701-cs42448: fix device node leak in probe
Date: Mon, 30 Nov 2026 14:30:45 +0800
X-OQ-MSGID: <20261130063045.321-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223058_598614_9242A3B9 
X-CRM114-Status: GOOD (  12.18  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt2701_cs42448_machine_probe() takes three of_parse_phandle()
references, for "mediatek,platform", "mediatek,audio-codec" and
"mediatek,audio-codec-bt-mrg", and stores them in the DAI links. Later
failures in routing, GPIO lookup or card registration return with those
references still held, and the success path never drops them either.

Register a devres action for each parsed node. It runs when probe
fails and, on unbind, only after snd_soc_unregister_card().

Fixes: 1f458d53f76c ("ASoC: mediatek: Add mt2701-cs42448 driver and config option.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 sound/soc/mediatek/mt2701/mt2701-cs42448.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/sound/soc/mediatek/mt2701/mt2701-cs42448.c b/sound/soc/mediatek/mt2701/mt2701-cs42448.c
index ff7a1bac848c..2490e764107b 100644
--- a/sound/soc/mediatek/mt2701/mt2701-cs42448.c
+++ b/sound/soc/mediatek/mt2701/mt2701-cs42448.c
@@ -313,6 +313,11 @@ static struct snd_soc_card mt2701_cs42448_soc_card = {
 	.num_dapm_widgets = ARRAY_SIZE(mt2701_cs42448_asoc_card_dapm_widgets),
 };
 
+static void mt2701_cs42448_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 {
 	struct snd_soc_card *card = &mt2701_cs42448_soc_card;
@@ -333,6 +338,10 @@ static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 		dev_err(dev, "Property 'platform' missing or invalid\n");
 		return -EINVAL;
 	}
+	ret = devm_add_action_or_reset(dev, mt2701_cs42448_of_node_put,
+				       platform_node);
+	if (ret)
+		return ret;
 	for_each_card_prelinks(card, i, dai_link) {
 		if (dai_link->platforms->name)
 			continue;
@@ -348,6 +357,10 @@ static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 			"Property 'audio-codec' missing or invalid\n");
 		return -EINVAL;
 	}
+	ret = devm_add_action_or_reset(dev, mt2701_cs42448_of_node_put,
+				       codec_node);
+	if (ret)
+		return ret;
 	for_each_card_prelinks(card, i, dai_link) {
 		if (dai_link->codecs->name)
 			continue;
@@ -361,6 +374,10 @@ static int mt2701_cs42448_machine_probe(struct platform_device *pdev)
 			"Property 'audio-codec-bt-mrg' missing or invalid\n");
 		return -EINVAL;
 	}
+	ret = devm_add_action_or_reset(dev, mt2701_cs42448_of_node_put,
+				       codec_node_bt_mrg);
+	if (ret)
+		return ret;
 	mt2701_cs42448_dai_links[DAI_LINK_BE_MRG_BT].codecs->of_node
 							= codec_node_bt_mrg;
 
base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
-- 
2.53.0.windows.2


