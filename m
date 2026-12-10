Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E84606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T9/Qc2BD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnb26hpO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=; b=T9/Qc2BDb32ben
	Hr6I64K6vBPAo571OZsD5svSmolZozEoZYkBXUol+r6FYRlhiNt6s5ASV94Drdys4n5DpADBelfug
	LZQFPh5qFJ21WMct4if05SKEDqPlCIX8rcNaGjVz/vXdZs9fGqtLUsu0esjzHnCJfOMuINm4rVsSL
	VzJc91JJBBaU7SS1Vr2Hk3MwX3kAMQi1dC2a5a6aO34Fg4E77IJvpmShIS1IAM8kZ/gfDLbrEUmAO
	okLiMuDMkEkN9eBgjzAFgHwhA7NtbqWTHEcr+uOG4NJaSD5wX8ptxHMSp+7N/JZLbSDIzk/ibWLRE
	+tGylURFLhhle0Ejw2Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf25-0000000FTbh-19GG;
	Thu, 10 Dec 2026 14:22:05 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1l-0000000FTBS-3ynS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:48 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4197205e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912504; x=1797517304; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=Pnb26hpOuMT0aeJ9rzJ+tKxVlKuMeI44guw/IS4w6HTnW7y0TRQmMtcmPljIMXT2H3
         RZwEHtx21Hdq5HvOCoKKb7YAORq0wPn8JsZAB8BLQGD9wyPS9wOWmojC/HBuxEPX+XQW
         xdfMoXgm5Pbn5W7rdkkijmhWR6+EJxXhaNpbQkfAtcChoE6KxAz7dlZJiCbjkkRB29JE
         iut/YzKG+WvnPJvgwm+2ilRxTfH29WZSzvduwLzqCof3N50austEaunmKzdeC+PGyJIt
         AaVya0dE2qXTW5aO9T38R92QJ+cCjal4ZiNSim+WovlSehUkHnn0nm8Y2CI0nXQpDAZf
         fLZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912504; x=1797517304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=Jr5j4wSyBdNZwrNVzfwKlEHFqpyvWRcG6kMsd6fFcEPj0yJGq3wIqEXDIbMVWsAtER
         aAlfq75ROIFIn44jD5Cqgn4jJOqFld6TjPm2RlmQx74HJyW5w3PNmsXZCgnmFLzIDuZn
         7dE0GuhyH2Z2iCSSkHquyYehv0e8/6bzPAgSimfdo2Te8n91rIlR8n57TbiJE2qaBEdw
         mWxdozofKduKXS6/mQPMe/eUyWFxbVpCuk30MwV9UC1yVImw41EWK6hUUJijt7NJOXPI
         eySV0hnUPp2nSwkit0iIFl5olr6DTM2EFR03w2FtigeYmp8Aa1UksWoQ53jxP86nz0A5
         lXgw==
X-Forwarded-Encrypted: i=1; AL+hErGUtC2GzVTd3zSZ7Dm/tcopfZx+JkfTVAs7fFxll9j4f6zXWrEFgy2xRjhUEsUhPKAU9T7fuIxMixSNb930nBwW@lists.infradead.org
X-Gm-Message-State: APuU4Z/UCCudgiQHIizq9j+O/OmEEw0ovnHCfboBSA3dL7c/gGcD2UZ8
	wKlj06+Me3QYfbLmbqWkJrMyRvnRFJLL9tuXqgeqCa47QJHgTiaZTdZQ
X-Gm-Gg: AZFdTZctYogF0jg8p/gVT1wolpyUk3nK7XYWXq9kOt1IkLqVZeCn24jp86yf2T3IxJt
	/bqrpxSdrtG9cwBdYx/Uh0Z+j0PvjBXOG1Chd1LQHBifhVNg6K39sTUlGDffK1ZF4X+O9Y9p0si
	NZRSH/hbPgCt/8w2MWIF/K4dtRybcXqzJinw5Cby7lU+QASvHqrGZ2IbPB8UAHTQeh6wJRsGHzI
	ltrIVzvLleD7kjEkKdz8XLLoMVqeIziscWc0ExZTsuVbVbUUPMCOf+DALSbx8h8vAN+aRQQ8xl3
	QXPPNikw2+9H7+IHei+8W+thkzCDJ/uhWDGp3v77K8eS5A0bOgQyCTxPy4p37KOB8rTfklWCFi1
	hmbaow/q57WAaYSmW9QesWDFRbb7MmVlMWE5TlwkyeYxVBsxyqDJNJxd+F9t7FTyg9Rf9Q5VeNP
	Uf+NPnfr988X+JemS3DM/2t4FS+KyTPQVOR6k93dhysppXN2isYeS3IT2RHE1LNIkL7wxUWrr5g
	EJTjtyBmG1roCDtMfGSgfg7wY18+m38NNCYOeNb/ELPepGtvFOpVY7fmae30T2raDpbSZOSoCf1
	DpKbwjY6IJitySwfvE6LoGDI4rgfw5n84LrEx+4xNRk3NvDo2DiV1/zz+2rfnd6Fv45bniNsqME
	q
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr106336275e9.33.1796912504076;
        Thu, 10 Dec 2026 06:21:44 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:48 +0000
Subject: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0TEV+PmG2AXZY3/qzSypHYsOGcmB29liY3lBLwzGes8=;
 b=+pOSr7kkyFb9Was3xR4nGe5C4zX0iV5TuHY39gNpA6joJWl4GSxIEP1LXIYpiIx1xWjrdG6Wy
 acrUvC2+XdyBbmDeKGi3z2xQa5e0LeW5ynJD0C2AgDfSFLHy3IaW8Ph
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062146_039581_562D3055 
X-CRM114-Status: GOOD (  11.76  )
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

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..d63d7864b7b1 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..d33b26d50754 100644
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
2.56.1


