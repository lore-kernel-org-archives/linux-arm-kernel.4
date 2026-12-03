Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C702E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vcJecqqQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOD1urdy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jOgIiSMPKgLnFFX+SBIKQLR067D/OXtYRfGGww5gYR4=; b=vcJecqqQ7dgokj
	ZzIEXuKkwJl20eVgCRiqHJN4YCtAyqqu2hE91UmL0IKmGNxndJ2DOAGsdjhXhTNibAUk08QoYKH98
	hnTQXko0/yjCiorKlmZJIGCAWyGxSznZkQHHy5vXAeCfwqn/4XN6yDvIKtvxpUdwreU0SWTJ/AheH
	DEI2/C6PTtf5h87ITFoO+BLlnkeP73j0KSzjuYFxYVY0bQmYsOIE+mnaWaMX0var3sf+Cj/4H74V2
	plWtWXr3shYrm3NP/5MpY3KZI+w7+nooWjIEvBhb/OhZtXDdjnALqfzT8zaFqLi3082WizX9ZZLxb
	sEGCrICLSBrpQjYr9Fjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ29Q-0000000DqPh-2bc3;
	Thu, 03 Dec 2026 08:26:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ28z-0000000DqE2-0xnz;
	Thu, 03 Dec 2026 08:26:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 019F44322E;
	Thu,  3 Dec 2026 08:26:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A39C1F00896;
	Thu,  3 Dec 2026 08:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286380;
	bh=jOgIiSMPKgLnFFX+SBIKQLR067D/OXtYRfGGww5gYR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XOD1urdyEpY6E7AZbZ37LXr1UmNrttPXuTjGj8d7/QEgtfA1l/SoFMGmC11QPBYKo
	 sXcZ4FsZFvxj9nM9+aH6hkZX8rvQq9vKEFSC31Wc2WFAmYmyRbk6t7UyERnhi2Eewh
	 HO6P0wPtZOOT0BBuS6meMYkLAworZz42a6j6eUu358N+0HPtuM5piuYmFB5bgA06SM
	 fxrBoUj4MenSAeDjsV5Uoyn/OYsS2W0xg/HjeTQ0Ck6BTNV1RWp0WYPmwShjjnThhR
	 H7H7kqGUwSSRN4tFvni54huzbUdSphLO3V8r3e1DBf2UpwFq4jCVw0SUUwNscfRO1M
	 LVH7Nl9tgpvvQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Carlo Caione <carlo@endlessm.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 01/10] nvmem: meson-efuse: Reject negative or zero SMC size in meson_efuse_probe()
Date: Thu,  3 Dec 2026 08:26:02 +0000
Message-ID: <cad4c44a40b888575f1978d2245d40af6b9d8121.1796286324.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286324.git.lee@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_sm_call() writes the signed Secure Monitor return value into its
s32 output pointer and returns 0 whenever the command ID is valid.
meson_efuse_probe() passes an unsigned int pointer to meson_sm_call()
and only checks for a negative return value from meson_sm_call() itself.
If firmware returns a negative SMC error code (such as
SMCCC_RET_NOT_SUPPORTED), size wraps to a large unsigned value and is
assigned to econfig->size.

Change size to s32 and reject negative or zero values from
SM_EFUSE_USER_MAX with -EINVAL.

Fixes: ad855eae6caf ("nvmem: amlogic: Add Amlogic Meson EFUSE driver")
Closes: https://sashiko.dev/#/bug/linux-0667e60b-53c5-4a5a-b9b4-bb6f8d7eb500
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Carlo Caione <carlo@endlessm.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/meson-efuse.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/meson-efuse.c b/drivers/nvmem/meson-efuse.c
index d7f9ac99a212..e8f384098be5 100644
--- a/drivers/nvmem/meson-efuse.c
+++ b/drivers/nvmem/meson-efuse.c
@@ -51,7 +51,7 @@ static int meson_efuse_probe(struct platform_device *pdev)
 	struct nvmem_device *nvmem;
 	struct nvmem_config *econfig;
 	struct clk *clk;
-	unsigned int size;
+	s32 size;
 	struct device_node *sm_np __free(device_node) =
 			of_parse_phandle(pdev->dev.of_node, "secure-monitor", 0);
 
@@ -68,7 +68,8 @@ static int meson_efuse_probe(struct platform_device *pdev)
 	if (IS_ERR(clk))
 		return dev_err_probe(dev, PTR_ERR(clk), "failed to get efuse gate");
 
-	if (meson_sm_call(fw, SM_EFUSE_USER_MAX, &size, 0, 0, 0, 0, 0) < 0) {
+	if (meson_sm_call(fw, SM_EFUSE_USER_MAX, &size, 0, 0, 0, 0, 0) < 0 ||
+	    size <= 0) {
 		dev_err(dev, "failed to get max user");
 		return -EINVAL;
 	}
-- 
2.56.1.911.g883d8bcb20-goog


