Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AE2606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WywMRbez;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdsSy/T/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=; b=WywMRbezZDDPzo
	eDii/QOBKUcOq9TlE6UFr4tw0CbNg3B31O4+TQZwP9Y1G3yQMhDk3DLyixv5FfcqjDWyrdUz2stdD
	Zz1wOW1x9U7z5FB7iQmkg4e6IuSWlCQDtsUOf5oeE5GQeCF1DbdJ+SKBQ2AorcPMfAjQrWyU+aSv0
	TMlt/lpJGSZaU8WUHlkr4QT79TyzTFaHLsAPmiaJ2r33UBmKos/10GsF/WiEU/v4A8VvshUhLx/Oj
	YsBxMbFtoy18JEzSQ+SH2ZpJE+eI+eCOf7qp4DZXroEkc9ZY1vQKPT+TaUGR9fMt0XWdPC2T14ZoJ
	uI4vxUz0bSTUpxmVschg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFTB-0000000CX0k-0kiN;
	Wed, 23 Dec 2026 06:05:01 +0000
Received: from mail-oi1-x232.google.com ([2607:f8b0:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFT1-0000000CWux-0FFl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:04:52 +0000
Received: by mail-oi1-x232.google.com with SMTP id 5614622812f47-582f369f7fcso920893b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005890; x=1798610690; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
        b=WdsSy/T/QfbKjLJc/S+ZLIIglYxeKhScQdHm40iu8nY3rSL8ccQPpBzu47JIhz9xak
         u8WUTrDWLV3lYIe+SKxoGpG72OwstnLMiZRJ1ErfvPe/kCY9h8O42kE+6JAZeyKxpU0y
         kOpxAFZTlvgPB28MPG3BKX7tEoKGd5FSVCcCUwKXrFQW/N0JqMCEcdjyHZ/jpC+3KNrt
         n7EJUKbr2yjUMs/NaU3KD5q13Pqviszwb2GiQq34WYeYnnXwcbYgnV3yYrlb0Rjul54E
         8C57kDueW0mHGIh6KbvwleMf/SEKSQ3Edh0bTFRY7mYU/bsMSyov0A7fI5G1cbgfUcnF
         p8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005890; x=1798610690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OU7Q1IkLvH0shzheLgaPrKe3jwHCqcF/7QeTyJtSl4E=;
        b=xklTnaXzKKn4zhjfCZi03lfF71mk+1+2S9CxFbct6WjpA88594/dZrvGa3Phc0EJQZ
         Zc4uwaOOvMtathOF4iNGvQMJx1MrSh4Jw7ZSzLglnJOgKW6l0Xhd2ykWL00IdazwgPc2
         s1M0miPG05yZP8Nz/ymmglZ7EsG5QB3J/Xu37O+febubFzxm2iuybmP274FrGTS4UQQD
         xxnpXuxc+wOqazOBb6poQpRBImjD0E2N3jOQv+jeRQj5DQsyb2N1Kp2UH4OexQ9jVbfk
         uXb07V2yO/kswmuQmcxRohcWAr9D/mL2B7tC3ZFKi2L03OrE5+fOAkj3qvPS8kyYCmqW
         QrPw==
X-Forwarded-Encrypted: i=1; AL+hErFpVGBTJvIUZ65JQblrqqh22dEkHLE18qx4CHrNTMxQmlPYQjL8uAIJWDsa4gZlJdARYbNrBhjLRkwtCr+0bBQh@lists.infradead.org
X-Gm-Message-State: AB4q+uHixZjdb7Q3eAi5ATIs9kvhABQFTdQsXLVKfBpd+wcUlChMgjY/
	gRlPLUK2VzXRm4iNnYkBHk05Ci58vOQM/vzmg9KkAExnko0N7yP10bnK
X-Gm-Gg: AZFdTZcHXeTsfl/TMd5f+W+5mjn+Anb0GZJscTsBYmgCLE1F723lyQD5gXrTIP0m3XE
	urhXd0aXA1X6YDDbegfIWZ3IkmEx57jFK5xpJ0SFbXglrX0tSnd+/BARxk/6T7CbghX7tXEWs7B
	IGtZrhDsBL/8xp4YCi9LwvslGt79FlKw14v0PVoNRhQYCnpMI7tPxvNUB7yZF1F6CacmAedfP9L
	Wg/aV1nkVGa+A0b6PVE3KQ04sWXEnYHuj+MFfyJPIuBaF7kmU4enbfmdJH8lLACWuPpEMT4H6Ap
	Xymi6h/IpLCH1F3ekdNIPMCh7pjyBGNhc4wIWkd7O87KAsSJRUF46cA9g/K8c4y6WrnRWBKFW7S
	V78yROuaMNUGbTOnO9lURZdV0ywuLbkW1tF485xQUMiSoOMEARgmSqiqa71j0dvLK1cgYCJ+XBD
	4ue6JNYKbv81tjFlMlzeASh/beHEBl8atbiqVbDuJDHoqHJK2+Lcao9Rq4pnUMd0TCPT8s45Ump
	Qk5380uPW3Re7k2SB2IO5/ZOqpf4ooaVFJXOL9kPyoE2oCyN807fa1R2u2K+cN6tAmWrE6Md/r0
	1mGCj21bHLhv5f3kBqd3o+JZTCZZNjWE9xujBCa2mZseHiaFW+6zew73tznF6TAjKULSvxHa+1Y
	Byew38tB9yVHZvdbWU9LgBLDcmTChC15GCMzn+IYgB8mnalVQQcF1IAkMsfSAS+ocGHdytmXD23
	AklmXhoXqd37vg
X-Received: by 2002:a05:6808:bce:b0:587:a8d9:c7d4 with SMTP id 5614622812f47-589a3ea4799mr3274144b6e.10.1798005889939;
        Tue, 22 Dec 2026 22:04:49 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/3] ALSA: hda: cix-ipbloq: Free the codecs before the controller
Date: Wed, 23 Dec 2026 06:04:19 +0000
Message-ID: <20261223060443.2802765-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_220451_105692_3F51F18A 
X-CRM114-Status: GOOD (  12.61  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver's remove and probe error paths free the controller before
snd_card_free() unregisters the codecs. Codec teardown can still send
verbs through the controller after its CORB/RIRB buffers are freed.

Let snd_card_free() release the controller along with the codecs. It
frees the low-level device after the codec devices.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..accab933f4b2 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -284,23 +284,21 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_free_card;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_free_card;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_free_card;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
-out_free_device:
-	snd_device_free(card, chip);
 out_free_card:
 	snd_card_free(card);
 
@@ -310,9 +308,7 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 static void cix_ipbloq_hda_remove(struct platform_device *pdev)
 {
 	struct snd_card *card = dev_get_drvdata(&pdev->dev);
-	struct azx *chip = card->private_data;
 
-	snd_device_free(card, chip);
 	snd_card_free(card);
 
 	pm_runtime_disable(&pdev->dev);
-- 
2.56.1


