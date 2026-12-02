Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DE4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ibO2e8M+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8PxnklN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=; b=ibO2e8M+YEanYa
	gQKv2zcVAaPuGbCxUBEspPzD2Uuld/RQyg7+j3uFlU3A8SIi7eNEzozn64Q1WKpvCygVr1zV/XL8g
	KchPP1sJiAisqmahJ+oKastI+FINnj2rV5011TwQHzmzFgWsfiPf2Zvorzu4AO/JivEWHpy0KspOH
	xOpanKcvoO8rD6WEEy8TiJwDHbcv8THrFJPI9HiHC7s/HK7pHIg1iCWoXqJ6UOxZLdBVSuRScRJfA
	3A1v1DULcGnZWsLfT8qai5yzf+TEGm0whP5kENFE7FMOHeRcplWDUvbWvm0qG5qPyb5Q5Zme3BqZh
	P4n67XjTS8y/g488tnGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkaX-0000000BcXU-2GI7;
	Wed, 02 Dec 2026 13:41:37 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkaV-0000000BcWa-22Ba
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:41:36 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so112415416d6.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 05:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796218894; x=1796823694; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
        b=G8PxnklNdw3tqFhoCZYZvJRfzFE1XOu6Hr8w7uvm/iqmT9NM+/Y2we3NFjJPv1G8qu
         cnxNYgaKCujAjBJ5RtmkQ70A/MT2AcMkp08jkjMs9so13rqaZ1jPPI1zbDFqNUEeo0WW
         5l78Kur3B2Mf67t8p6eOzsR/r2tNOr+Xt7A/W2shYaYfv3NjsKJqwaQ3RhyfKgcRMpo7
         OTtWusGCgHoxsudwb7vxL4FMd9FtE/mnK121Cy+DuuQkWxwUKwZ2IIqndHDdB2eqxPy2
         btXrlpYx/UNK5mQQqtUZSStQzLtR9YSEiKLpeibY8bAyJi48UpCHmSG2kwisl8WX2EW7
         CpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218894; x=1796823694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMJCTUEzBAuaSjkTouPqFGJTBK5NHNUql1/C+MrJPpM=;
        b=BnEoG5EdErGnniqicdd0L40Vz91xwrhWZ5ss/hSgVEMxAB1FTFGoLos0kFDta/xxKU
         7TtUdNm9+kFeu0ByLt5+2dQpWsO/SrtrMTH8Wu/JsCp/NFNBLuonsnb5e4Chth339AjG
         4P8JVUqiXF+yWdJ/Slu+t9e6w7FVegISNVplIhoZ4Q8hGsJw3XSjKPrVaVSG+UD4ot2Z
         552wJ+P5C5PWRMls54+F661lbgn1u29db7epDcIkMxiL9E3cDBhgNoDSoQyqfzTfpwD0
         8QERjpLC2Km8nuOhJ56l5KadY569KAf6izhDFupFWofWiane5K3zOO0uBqLRQH5kYnvL
         jAgg==
X-Gm-Message-State: APuU4Z8vex25hqk7dmpNAxXkSEO9IiCjBYmixX8/9+s4JgcIAd4xY46i
	gSackRZ0vDAqevOfHz9dZ+C167IKzX375o/s4FE5m3dvoeXm/quxOfYn
X-Gm-Gg: AZFdTZd1oAmFELgL0LaS2h1YawJEQAjyEE9jXqmViqbV4RVNqcAKeomJ1VTw1wib8tM
	2tbk0wIPfOFhcheHEfvgFnU2w9dwz1OX7zOf44aL3AsjiVgsWpHGEOTOF72L6tNG/DtzSRkKKi0
	r4ZoVUVZpGpJl5MIl+U3YOY/OKxOsk6BCMYRZ+xGte4uCnUpTcw0T0LRMqteMjQehKTOK+2CG9J
	khphUVhnMnf2AyDk+Hg+Gy6siHjj8LVctDzu88Bei5VCPJYpC/dBmTKMiyrLtW1ex5eJXZefk7s
	mRufy7lfKbR1j6aORFgT5jTdDWLN6suhy3oEJkkmQdFKow6Rt4363gnu8CrtsbSOW5gjdCukyT0
	SpAOX2gVG3MuO4Jz8qtD161D2Mj4KEst1RQEpQuMMN9wp2s8gH41oeH6MuVM1OEeCTC+ALGKKSS
	zRu0SLKIW67FKnsNyHmGJ3h0cYi2TnxYaPmWOnCCKE58TprNWSRIWwzIHHJ5rJqf53Xih8zoox8
	D/qmrK2MmVXZqH8B1VUtI+KmmCHcO8+NFDqd1xbb30IlwOFNp0Eazed9rljzUL6W/cV7YbSKNrt
	/1FN4C/eC3GCsmpKbvjX3FHjPv0KYRPQpX79FLWwqYB3Grir+Hdv
X-Received: by 2002:a05:6214:4014:b0:91e:9cb2:d528 with SMTP id 6a1803df08f44-92134b88e30mr754508926d6.47.1796218894093;
        Wed, 02 Dec 2026 05:41:34 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0827sm350824776d6.8.2026.12.02.05.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:41:33 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: cix-ipbloq: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 13:40:28 +0000
Message-ID: <20261202134028.3369-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
References: <20261202132227.2781-1-sreekuttan2156239@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_054135_527394_3FDE36C4 
X-CRM114-Status: GOOD (  13.29  )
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

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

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


