Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C7F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ip78PJgf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+83yrvh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=; b=ip78PJgfbLPD0UtBznaN1sHVZb
	G42NyYUqsV0o1LGMcSPtvv7PgI5Lv5Q6gvnMkq4yJT7HlXEtOpsbdN+4BzolGUO9oHtKUB6OadcSH
	m4P50gZzGyO2+asRlRjDRJDm5U7zjYpmPkrTTmVyLZH1cuExtZtqKLZcKXBY8+g3lPNxlhxkkc12d
	JlbIjjOzg1beRKl1C2d1UfOCNk+hSImIeQRUC091Ft5hnLjaIpUYVawEwWhMuwbwV0v9LhHwJERyc
	ft2NYpTHGifo2Da11TFTOU2SkRRgE7dwB4uZrSV6UJUitzoBpznAeSQrLf9E+WPxY60NHLxad3Urg
	pJBUDWfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkJI-0000000BaOc-3OKV;
	Wed, 02 Dec 2026 13:23:51 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkJF-0000000BaNb-3xqt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:23:48 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b589050416so6548163c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 05:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796217825; x=1796822625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
        b=d+83yrvhtcl96SDTUB7pE2D4cwWbJv92nRK5FTN1GwVvIfeVnb+nWGHbCcuffRh87I
         eTEqTBGgjcm/3CPwnU5SddSHh3YJRVRHFu7sth5HM4NtWwclmn7pq6JEMGz7+98qtKrk
         G/j025cyQz10q+//B139x2ha/xRbVZYSNAQYBdqNQYUzVXwBnBGjkGriN/Oam37eI8wa
         XE4C0k4RxHcaEw1tpAqawYYlxqc/TAsOZUyJ7SnOZzvtJd8xxa6eSqCKmlTMNoYjAgPw
         e6T8DJgHADUSHekVZI6Oq1qNLdE+8QmAH8WwYRpJjVmvraq0mIzTx//kDEKDAZSOMDGe
         OdEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217825; x=1796822625;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5E2fdtErvqscOJFZLSWcQ2IobpWNyo0TGCr/6yXPQ3E=;
        b=EJXl1x16TAbaPPBHFOQ3muVNSmDniRqdt5BCc17MpcG4J7t5XanZhvXm4xkZqD/F1F
         URAo3/Ma9b/BiJDxCU57UkGIdcFiLh7D+fJiARkEZO6L2UMzpgNJRI/f1Vh3r7njjm9X
         IPN+G0wm2ZVnV+LbaavBWwryJlOdCY4Poo5SLi3UFNa6Q+rxnF+M7jvAdy2HkM6qYJbs
         gJ3jo+U151fJJHEolbb4j6VxWQkPGGcaI2/iqa51dPvDNQTZJ5GgzOvxsMkCMAXO0aag
         aTgTa7eyuaM7bybxUXYLstZ5SXM2KZmCY0Yw6EZ6qwb/7pq2KllRoPLvmhcOFrrCWiQu
         bGPA==
X-Gm-Message-State: APuU4Z9amyfUATpgFkQgO+DcZTqc6A/kip/4YRAB/JASbYziuB0nvpJx
	CeMzeW+EBQc8IPgosDlnKNAqJ+zjnwVaQBPQBLFDy+7+I+xFyWLSIa5y
X-Gm-Gg: AZFdTZfYP2AtkETqmbEseEIyVrG3WPuBJAidY5vV8p/I+94UZ5ygQpafuzG8H1BqyQB
	Tom8KLZx1wRTe1vnGEVcXrg8rgRt3MjJBN8Vj1vWkVbj+y+MPdMYrtC0OTt+tmm0uJXbizwQMKG
	tvqSjTtoyXXtATmxOXJG6t1TEdKq4lD5xQ9jg8yQbVpIjFuVSLT3dloOQFc5Hqrki1z7FSURrQI
	X20s8js2TqdQMrKAIFwJcFyGP8wvp+ba4/vD8QM3NsdGubRmaHGUX2HDDQWVMjj/I4qbc++2GWE
	zNZ2pFKOO3vhmFjtMCU6UFl0xgHdLbGixdYja/GIf2H8S3b8+yKh5Mk3FClhmZ4m4ix3RJUWS5G
	1ruaPhTYFJg04ALwR0yz5Ro7/MoQJhnhAN+bl0K/cb7x2q3DLr51wQB3s5U3RY6/caUliUkLNYD
	hkYj3alHbgVvdMxcJCXaXEJmMpiQ5hKsoao1K2IgZNzJlwOIckEN8UarTde3OMnzrL3WSd2lwX0
	YA05MYqZamVKxzHgZquWsdiTg7It9frhgQSXVJYQ9UtYWP692Xf9XotcUw7NLXRuDxlF8JI6oyQ
	5G56tYsoFlq4BHKv82tIkbyKLBfpu3++wP2J6uvsp3ByxJHBSGQ2
X-Received: by 2002:a05:701b:2091:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b556912a4bmr43745538c88.32.1796217824984;
        Wed, 02 Dec 2026 05:23:44 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm93292870c88.12.2026.12.02.05.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:23:44 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:22:27 +0000
Message-ID: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_052345_981803_95B0DE9C 
X-CRM114-Status: GOOD (  12.61  )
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

The shortname truncation check uses '>' instead of '>='.

When the source string length exactly matches the destination
buffer size, strscpy() truncates the string, but the warning
is not printed.

Use '>=' to correctly detect this truncation case.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..2deaba95591f 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -163,7 +163,7 @@ static int cix_ipbloq_hda_init(struct cix_ipbloq_hda *hda,
 	sname = of_get_property(pdev->dev.of_node, "model", NULL);
 	if (!sname)
 		sname = drv_name;
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_dbg(card->dev, "truncating shortname for card\n");
 	strscpy(card->shortname, sname, sizeof(card->shortname));
 
-- 
2.55.0


