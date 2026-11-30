Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DEB606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cFL3LKU3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6p/7rhR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=; b=cFL3LKU36MK8EH
	2rNi7WS7JXT2dRQX+SVKNnpa6cL52RJ89JRaTMwvNK+7tbzWqZUVnfPaeQMJZ8DW+mrAaLaHnk0o5
	+pDmQe4LbNnZ3EEF4FyOodK29VmynDXl4eFoCmA/C8Eej3m3n/1RVmrAXYDyPL/GTO2FOzYs+xvdq
	75/1j6tWapcj/liO8Z222TAudgNI6/5skry/cPIEOPYb+1vL7b5drdlLuPiwttoSd4/mIfnv3QTiC
	PboQKf3E9ux0yZk6HmxHAr+flo31kVFWJrz6vFeQXRcyL8u/sS58hvrZQx4XzpmQbkQ5Gu938NsgZ
	bC15zDwlVK3ZCT+BGM8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1jJ-00000004mR6-24YG;
	Mon, 30 Nov 2026 13:47:41 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1im-00000004lro-2lqB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:47:18 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1727214066b.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046427; x=1796651227; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=X6p/7rhRmriSTDYcQtqi++pDFvEBz9Y5z/NLymCFZMLKL3JbZaJm/eLwc2FeB5AiDg
         noXih8QRz/XNUAqM7H+9RtnxH9JZ6h+FdrT2/aPzxvJ5roDeLZq++U0yKMcNgxEUO9Hs
         e7tuRle6MxpTDtjsN8AWs49J3opcRhZsgZ10VNXfb2v5CSLL5Ez66oBwCPblYEj9+MzB
         DK8o4uUBcG9sxlSH+KOuHC/Pg+1WZNfEqlXVVxRzIkDpqc15mtY2xm3d0H9cmvnP9m5+
         zUvkwA3t3SkcmE6zkuY4YggB09wvkLD0MouO5r5ipPne6buGCnKvTNzpoRnTS29CJ7f4
         28/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046427; x=1796651227;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=J6vS53es1+MNH/2piK0EBrsZ2n92QSgI65/0hFZPmEkqBqBHh+stjKbd6/bomyfLhA
         Zr8aplTCjN21qrX0KieCxyCq1znv1vz7Fv+Jmx1EAYuxQCAURnwZsKwSIgK8g7UvJ4zc
         2nbvx55V4M2q2xQhcZtYNiyIUEo9x7fKE8YzoDGSgUdaJ5Ft1TWAEK4cH7eMimbvQD3o
         FnOYl7rRRUX5ek804lKYzRrM406A0TflqwwQiayofiH+hua3J412BYs3fVYve2x4vaE9
         T46cLjStZDQjZe2FnBAbHABgpQzHDNeILRtwVH9+YJ9vZdScjFj4I1EaGir4vnSOC6c1
         qgQQ==
X-Forwarded-Encrypted: i=1; AL+hErEs1pdNKUwFZfUi+pfitzw1aegp9n61AakcwtfzISmc2qKIQfQ6KLbSF7MtawcVLH2E+sX/l42KYsPW+OAMt0//@lists.infradead.org
X-Gm-Message-State: APuU4Z/FRZegBydvJe9VEH6SX1mvmlr40f/vLnrpAnl+0vSCp2lDf8mr
	jZW0aht6+lQu9vAILkKfPuRvE3Wljw0V289C0MAZDuh+srjp6MBQjiBq
X-Gm-Gg: AZFdTZeR6NaofL1UZYvcw8dCRan60XASCv7OfpVImNrFp+Tcie3e+6FIY4f0znaP82C
	chz8/pwDFR5J72A8bk/j6PDW/iNHUok67Evq6aausNsm5P8U+XX0mMj/96iSNhLkUwYRycdFopO
	Ujt7HasmTyT22hNQtUXrza5EUzAkM5qzeNI6tcr8Tq902Hhu/7Zs3iXdNRvD7er42U0HFl9XFfq
	EPz863n98wfHGBwWjjat3tHlLFJj1s/C4KrSJAD4W6jZAggs+GR2nHO9VMNzI7eFnSoroucfLp8
	/s0BWGZc9gKDrnIeMKQ8zY7QIg9zIj0NaE1B+Xiv4tC7EJgRH7I6Zyrq+ZyXHztOVGqJnEXlujm
	COpK60HzqS84r6qxhLv8USpa5hITSGSNvWRMzrrLWbbSiSbka52c/ip444a4eQen+PoFovDn/R0
	pJkYqAhZsItX9rk10qV6ZKMSPiDYFfQhXzlYFAIT8FH8PlIYU6493+zv4NostGNGDAHFXGUec8O
	GDnW4mwdn/HG7RFt2VCzyLHlfF7KvQPGP83P0WU3Evzxx/IukOsVTGd5w/K69RLLf5qQWxfiaVq
	BW4oojbC8YxSuV/S1XVk6sfYavoS7TZfbFiyAg==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2473542266b.9.1796046426560;
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:24 +0000
Subject: [PATCH v4 10/12] soc: qcom: socinfo: Add SXR2250P SoC ID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-10-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=a5vn5DpVaT8mu1GOsOoTkuEehrYDYhqnWR4mvsXIO3U=;
 b=VU4PP8Xo7jvwC8NpcZuPR+Qbd352zlVm7J6d/6Wh6oVD11p6hMC27TlcC9zyFZFEFwhb/S3fJ
 ortYvx87E91CnpXGI4+dlQvDxgTzKbRt1MS0xBNrY+ixKuy6dFScRic
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054710_822941_9DC1FC85 
X-CRM114-Status: GOOD (  13.09  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 18105ddcf04d..72d282f17b0e 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -529,6 +529,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 317dcc26c504..3a3d7c7089d0 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.55.0


