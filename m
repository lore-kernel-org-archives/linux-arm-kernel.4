Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14D7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tVzGKiAW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9+/nem+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=; b=tVzGKiAW2UC7gV
	SqOhFQ+cmNjwIIyVT13F2MOc0XWW/kmojKlgaNzQlj/IyThhdIbOAYYsDIkrhzA0dYgYYX82GMk0u
	aFMqFXe2NkWoVoaxJhIlV7oUq3A+Vnqsp8ilrP5VCc3DizC3o6zPLHiCbE3SIhn6M6VIOU/DL00wp
	/YodEQ8bYFDFJapkT9p/umpVPH9OYdpnWsMSikYNAUu0IVUuSroEvyT9OymUReAU1W7Z5+EzJm77T
	D27NO/n5zHubNdmEY2ii1gcREzNV+L75OdRfAbbhs3lSruwIWRUwCCSTSNACvsioHOa1H/C5StOyZ
	EpWtMYEueaSgjxTZSfDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iw-00000004m2t-301W;
	Mon, 30 Nov 2026 13:47:18 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ia-00000004lkK-0Lz6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:58 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so72653425e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=M9+/nem+BGhmStx7FHnP7Nv7OFT47ADCADp+0bYjZOe43U7JI6Gigln0WxGt7+T1ZU
         Vq0xanDprYivRXSS0NWlv02l8HaHSk9zAkK99TxLU54VAJwyDLfOtaK9+DX8en7YlIV7
         i3P2HGE39+gaUs6linvcfLC01rV1ZeGfvk5MGv31VrNM9gVvyoeGLPIEpAnWY1rOJ+WB
         iYm60H0dDStQan3JLXvPE2Cjm5Re3paWBl49A0ALUi6fyISd80PBsYhOiIcYaJFB8dJM
         ZGQRhdnYIhFMjnvG8EgFL2liXzmEMUBipyMwTsvsVZTH+3Lf69+oJBT4+WwLzZnI+egC
         iKAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=MC+VIAy184nLMG24Sp4AiDqNGS/RiPAhqz1mZ1mGrMiutyi+XrvE+kXA/1gomxy3AF
         GpcraUy39kZBH6yfq27ErX2U6jnDpQdUaIfGLVm5pUYE+Et18Jw7/QyU3lUuKGBs20P3
         H1Y7QTToHOp4AOpopflGxFSmJ7XMbkg5QfmK1jAHFJChvbFWlwpw2HTusCcCCV/s86rw
         Kv9wZdvrNwk+1SGEqoMNP9MDhuoRAXLApxQfHytorta1ISF2CngpqwHMjMxVWSgcuazd
         Xs6FfbbPi+3hD/BnYMzVFysmPNGFXtSDP521iNw5hEpi5FuSiXq+A40IFP7kcKnM7dFv
         S/cQ==
X-Forwarded-Encrypted: i=1; AL+hErFWTeycJvAOqeDw5vLS59B1V0mK/aZJiz6GTEFh9iiEgq9FR7V3CVGms9WJz9bViZ4eB63DGcW4qeTX4x9b3DDi@lists.infradead.org
X-Gm-Message-State: APuU4Z+F6uXUPmiEnPozObWGtzVE9LurMZGmxI48q3SGI9OiiL3V3oZE
	Zs1pjmz1m7valbHfO7oGEA8j720IKhlzWS/TN7wyCYStp9sejL9IwrP3
X-Gm-Gg: AZFdTZeH4EoFM819hMjxfYPUTHFQzkfEH4h5jy7PSKvNgdRfGser+ItmLTz0QT2QS8E
	UChL0XNcHRIiF7CllhOIUCV1Dzz0nYSSnPSuEAZCyK/jFOB8tgTg1vTkNehNuZwb0v0flkZZbmf
	xwcOOIk8/P2hzG2Xit180hQ9/q5YTb6Et6MlXr47ndrU4x1xxfXHjISlA77yEfdGybXtYR+d+F8
	/9lM51DRQbhv9SrQRqG18QyB8F3RDr9rHQpvLJXcJn8Wbgik1StAdhuE+oX7ntuJhmkE3k3T6oD
	zrF6SNvpJ03je1AwWaaBqJ4FAaEblQ+bFuQUXdSGL9BLFM3NL5K1xMI4/SGmaaSEtbQH+1vNHjg
	jRIDVrdbHc0fwWvia1/mAOqnAPwaiAEs5SZxZvUZXkYdz7a4XxqTrU2Ntrfvohp6VguNB0ubTQc
	G4sJKlGR5DQzPySE+9csUvI8QufV6YQJa2SQGXnS7iI92C2ORdCGQe1N8IwLoZij2DHK3u2c+Vp
	eqA+1m++PsGeH0YZDR7d386Irxqz4c4u35e+7ijjLARcVdyJcQ2db8dO8f27Btt4VF2rixGaHm1
	2+Qk36DGf1Wmxg4GfndlApjJj5IAHfbCehejqA==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054656_151881_59AFFD2B 
X-CRM114-Status: GOOD (  10.60  )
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

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0


