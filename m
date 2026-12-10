Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527C9606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qw7wC83G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STIkVkLe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=; b=Qw7wC83Gwyws8b
	NbuHOsJFi/WDBHsdmxu8ST+RhrE6W733gnOWriP4Yd6T1X4tXi+Uld+UidL6pk9JpgBP137N7jefu
	cwkyr1uhxhiJs1hVgTDThmukZNH4H/9gl+THVlNqHIiBcpK3jdYTvKcB3BZU9t3UFH0n9o6owT6TL
	R/D4CmFiLAAxVxWPwirK8FOAz6KhuxmsBNbZiJso2ycpyNwS/voEbrLXq02lpkLADcd/CoAAdQxfL
	T42L+iZxu7j9VfsBson/t81U/bIFVLFDLXwIhjKm2y5j+14AjCB8VTjVJX2DS+ujVdiq5JpVvSipd
	efJ6M4kFP+wF1VvLZAkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1b-0000000FSxy-094p;
	Thu, 10 Dec 2026 14:21:35 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1Y-0000000FSt2-3Hrz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:33 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so18277385e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=STIkVkLeVLFu/gp7EW/qJBXn4Ph2sIDxT+B2Tgw1RxQVCVge89gXBI0SEDkGVqrlQ/
         HWOrZhX33lF7deQ/cvKpbfCYcSCG3/IWHjgF5q58PLppJlQewDoJG9yG2nBUxysAK49N
         U/FEtWw2PY4dQpC4V2oi1jNnYPTGNYJ9Xop8MVOnb7QiLlx48Ao5o3A9poyCaeNq+XM2
         TOljrgxMOgCM+vL6XUyTrh0E8jhEgGeJkqtk024RK9wGAVr4/A6VmtiYa5ptnNZjQZqe
         h+X3s0YMFiMdQe7D6bC1GQ9MdsW0OzdUbZmHb4VbXxwEW5OtCJTW9gjyMgezD6w0Yd6X
         eOig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=b4jRta0xDkdvkQIayj16//kI3o4upADJmbyxF7IBWPeRa4+9I3XHVOF0C8jDywTHy4
         TMpnkW2TUAOWGDbshEx/RdMmDNe17TomOcdNAEf+cmvKe+z+T+rUzz2aTduj68kxrYhn
         s1IN9cxGzqR6cThhuy9V9hyEnmSHVh/nu2rHkN8Q98UuFahxS9HoIqEdppvgpmV1vQYD
         wj4e4cKIGHvbKy486hkcyHh4OFJUJiDhu4mnav0Xsn0AETjasK0XWXtO9x4uM6bzpg0C
         rFvyw0UvMZEe1Iu/mDUML9xIEPo9T6SNAjo7lQXOdl2int5TZggZCNFiBj1oBftosXbx
         +zAw==
X-Forwarded-Encrypted: i=1; AL+hErF3sgr55XGJwp6aCxbAIYEd2F5K7CED9zE1pgEvnuNGcv5vuzJj3XAbHrtiAnlW0ZytgtDO7jfJ4AuGRBLx05NJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+WzrhbkI4DzPNjtaCwop8sbwE5s+mXygNZQP6vcS8syvRS+j3R
	tIiDlck7vi982thonNYq56mLP2hCXqgQJJc1HkWyouczY8CKW61RqOym
X-Gm-Gg: AZFdTZeR4wK0SxfzfETnrpDHgQIIKJpDeJqoLtcfKVY2Vk6bPwHMs0bg6fRqVqDRvh6
	ifuwDejYRr6s+GK/4FM7fy9M/1FjcXz5PUQvgUJ3Pw7KZFzRrwqmQotCCiVr1mt3DqQ9s6sO+BB
	CWfBRXkV+2of+4JRQI6CCer40BGa78Qif7JG46WaUzdW+5V2xU9wFzrlkyvjR4PkLOAM3QVoMWP
	IWSqK/K3qpPB3bagt+ONcAz55FtNcATDrvJ+FMly30E23EG56OObhL6KU9SXQEn2qoF7AqODpi7
	PoYfRdw3N1MJ4+ETXCbZWnQ23jEU+gh4iY+KFfndeaDDG3R4Yxxt93gXyjj9H01ztvTQ4Fc6Goa
	vjCyGXlqaTdZKnuZ+oGWU2BUYb8vVyVFS8zZypw9FQHMLfYY9PTGdK0NsoKQPPqFFMNWb511dRB
	yG1CMQbWWyAuknbTjTYdtvv/wfQc8HSTkEABkonuyOwB0awWZa2+x8s1JHS7pBCZCp+SHt2TpO4
	FQGfTimvyqYfb9xpjXoZfheHxFADcEgUJ7hVZJbXeUq8hQDXnF5djj/3C4d1gCwJVWBBjXu1E/E
	sPOXPbjYDWXkrjOVlL6SrWQ7sYh8wYfdBjSLK9Hr9u2A3QBr1tpcuvw/9wvXMySPrL6cmA5HVQN
	F
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062132_868570_456ECC80 
X-CRM114-Status: UNSURE (   9.03  )
X-CRM114-Notice: Please train this message.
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

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1


