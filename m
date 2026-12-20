Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA87606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f1WZ86YV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5+7U5+O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=; b=f1WZ86YVeOwJXg
	S7QWdRJWPEO708JaP5d2pfprycS8rH4IG2lJ9RpmeMwSnRppx3GA6Qm/w3TJCzgKGk/Nzxi22rfSm
	Z4MST8a2MfB1ve16VoR91xxffxdKit/XosMkP1JTaEq8n0dJ4XQ7rc6La8iSjs9RHj5mxGRPNk96F
	Qy4XAF0jNndEh+u26diOXUpfaMt+XsaEVJV4Eu+9HC8ze6pFicAdw23gB1odHEit4lwyQqDuXO6oy
	MvNGfkINaJx+S4wo8dyxL/kR6ihfNML3oQFb+O9xJqirD2z6IxvmR8l32Zo6s02WkdQja0Qj9ZDFW
	tjxbXqPNK6zm+EZPOpfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRU-00000006PKN-13no;
	Sun, 20 Dec 2026 15:03:20 +0000
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIRN-00000006PHM-3aI3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:03:15 +0000
Received: by mail-qk1-x72d.google.com with SMTP id af79cd13be357-952c36154ceso79950985a.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778992; x=1798383792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
        b=t5+7U5+OExlYUtuQYV6cF8ZBpb1dLYcAATEzl6Lv5mvW4Ce31khaLdIwGFdloQqeyh
         m9YBJT9WCx6H2boMH3x+uW2xxorfJAQEbxkcX1PE0F/K9RwNW+LyHLMPrXY/vUIGDpuQ
         bG2UGIivxV/A9dyshiXULKLqtEWVIXf2jIS2XqIOslLmhsFc5xkFI6OGCkS/qdUcoa+P
         u82c2HX9rmrfk5M8IKoweTco5ZVVtHEw/2e+QhmmdJx1P40EXB/clNfs++o2d5ggSDZP
         5QXoa1pPVRGR879jb1TU/cayYihZe1/8iy2N9MRQMXIxCdGQ0m3Eec3BMQYyix0MYZ2a
         TSFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778992; x=1798383792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IERp9sC6LaIO2lmECabncEg3g36opHYh6hp3tCQb0QA=;
        b=QLrhp6gbCWY/gpfWODyJmXE2gSXKidxyTWkr9+4VpijXylajLOpQzznMnbuoPd+neo
         Fc1mZzpRb9uXXhXbponCqka+UQOlSMHXBc6AnfDAhhgGCoPeWbjJyNB+q7HC5e+WZ8Qd
         tbOPMgPQL0AxF7SsrQJcG4Q3ZB2JpQ40GjYxAp95pjmLXoTQpI34vOqP1bbI5xSwmvl4
         4C2ZNE9pSu4805g8GRVbMVMFPLvquCfEGsy+oy+f8Ooak+PnLwiezzNwt3mxG2pxwYyN
         xvWWJWZnfp5pEzBA8lh44X5xqwvhvgqZH+RIFnxdTIfc+RDafm6KO5CcgcfRXkgpZMhd
         VG8A==
X-Forwarded-Encrypted: i=1; AL+hErFAcIClbLO+jr3uOK21+W572nMy3vG1YyPahrKKyIFdmW8bwTx9JEbx4c3zTprhPB/Rt69eGwMeqp7LNnkA/g0T@lists.infradead.org
X-Gm-Message-State: AB4q+uEgUz+Y0iPI1sKRkDZs+JM0NUtqX+pcGB3k98nRZFi2n0kcZWcD
	6mafVB4ZgIZ6yUK13+No8hmfvNj19DwTZ/NR4/Qy14Vr85anQCLS+tLGtSZwR/6QeIY=
X-Gm-Gg: AZFdTZc1qy6DnnZ2FWoL8b5b7qSSS5AVtl01ROHIqoL5ZLzqEHj6/OKfCX9BECLk1QR
	d/nBFYNcmlfubZo41pG2b7yfOWzvW+/AIT6Xn9TZDuvbUi/AKuh95iE5ASyHVa/izAUWqi9HOCT
	ChIkmewW811lgxlbJnLXtPVfTojToRXQgS9MjN6m8P+AvhQzqry+vagZoK9W9ZD6G3wpH//YLcy
	26YzmRS/krgAkD5YHUes7DjaubYPz6PYSUewZxpel+Yp6jfTuc5A0OdJ/BZPFfLQ63RV/i9qxvR
	4LJXAYboD2poLxbHnLJ2MPumcU3R2AVV7EpINdwO0JqHsTamUphDKzgkwGm+/kxd7oGlAyex7pf
	9tM/zFuUSwFGfdNL04Ar2S/1zQ4EfCNHOpAqREsU9agTnOGaMiwALhZJ5UFNRM6vIQgbwmQJJXJ
	GPdYmZReqcheqr/Hf2vkXVz2fIwjwARoc6L/sLixMJo4uGgNQ9ID9lzRJRKvKgj+jQweYoWtJi3
	sQUFEeRgSyhV5xg4ECffG7BmKuIRSqutctIiJyGzSBBt3ljje5ZLes5lF/UlZtt5R2ht1L4S1d9
	l3jd2G8Vnj+JML+gdaO1AVsYfPlrwf+Fa4atZ/Ef1KX9iQqu8R+E0i7zBXlzoEDzGY8vFVGVR5L
	LbkEOUDwJyV1hteoUJ7fKXaEAvx3VP7+zSPYIDmUItdW55jqOmpwbec/NLdT2D5K9JrsPh76Ep9
	v54kCvY5794/akHjTFeo5IlA==
X-Received: by 2002:a05:6122:e46e:b0:5f0:4edf:9e9a with SMTP id 71dfb90a1353d-5f1d896c9d9mr1248882e0c.16.1797778959974;
        Sun, 20 Dec 2026 07:02:39 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:02:39 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 1/6] ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
Date: Sun, 20 Dec 2026 15:01:05 +0000
Message-ID: <20261220150110.17055-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_070313_902345_800D7207 
X-CRM114-Status: GOOD (  11.24  )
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

In imx6q_suspend_init(), __arm_ioremap_exec() can fail and return NULL,
but its return value is not checked before memset(suspend_ocram_base, ...)
is called, leading to a NULL pointer dereference.

Check for a NULL return value, free the allocated OCRAM pool buffer,
set ret to -ENOMEM, and jump to put_device to release the device and
device-tree node references.

Fixes: df595746fa69 ("ARM: imx: add suspend in ocram support for i.mx6q")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-imx/pm-imx6.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
index 3c73e2cdb..affb8469a 100644
--- a/arch/arm/mach-imx/pm-imx6.c
+++ b/arch/arm/mach-imx/pm-imx6.c
@@ -523,6 +523,12 @@ static int __init imx6q_suspend_init(const struct imx6_pm_socdata *socdata)
 
 	suspend_ocram_base = __arm_ioremap_exec(ocram_pbase,
 		MX6Q_SUSPEND_OCRAM_SIZE, false);
+	if (!suspend_ocram_base) {
+		pr_warn("%s: __arm_ioremap_exec failed!\n", __func__);
+		gen_pool_free(ocram_pool, ocram_base, MX6Q_SUSPEND_OCRAM_SIZE);
+		ret = -ENOMEM;
+		goto put_device;
+	}
 
 	memset(suspend_ocram_base, 0, sizeof(*pm_info));
 	pm_info = suspend_ocram_base;
-- 
2.43.0

