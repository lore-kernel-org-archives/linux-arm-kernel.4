Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7222606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r+2hUXs5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhE6BEiS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=; b=r+2hUXs5GwthGR
	VhZl2Bi+8exl5bd/Q87tSJv6Kusy8TK3Io1ICDehZGD2cPnEyQZAfR3SW3aawPtfAhoUOfF163kUS
	Jr6u0kBs7f8G1TYjDaGhTM6/3nH/SF4v9pkbHrgZNHNrVZqu/Q3E2m6GgBSn938d7FBVwZ4JxI1+i
	d9Ed4sRQM6COTLr2QvKE7J88JSJG4e0PxsTPtaqohmGJawluslhiON7QjMEx9f9lLlGmMzeIZtc/g
	zAjJGqy2Z9iCzTQ+AxgRuuQJJHDf+fggl3WHPnz+yIbSgi/ebrtkn31OuOT07nEiBIuZhC5X6Xjtv
	oDzDycnYaQCSveqOu3zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnw-00000002Inn-1hTU;
	Sat, 02 Jan 2027 09:53:40 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnr-00000002Ij4-3Kh0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:39 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso65197425e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883614; x=1799488414; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=lhE6BEiSsWVFbw+YRi8RSIgBJgnoQdrj3hoNdJPJT/1VruuYdSP4VPKdIvMxEK509R
         tu1gcaVZ/DBGS44Ag2CGamkwIkqRo0imlql58wx8gTrHJ3Dq29ApjsOesvbJ6V7qQpbg
         8ZYJAa9P7+vGEhc/QqfKNZqqGdvLYOO+TYT/PXdujqMXsoGKwmteNemCKzVFKB2VU2EG
         us6iVqmTxXksVXSCOo1PKZAPPAi6pAKombuU3KHDl0NA51SmvDKD9/i50sw16Owhb38X
         DwDyg9uaAKTWBwO+oKA+iHhWAbdmAJ0QV5sOtN+EK2dYmhrlzaCXOswQFTwcYBIuylzl
         7ENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883614; x=1799488414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=USU9znehFKzuYkuW1vXM/Ntvod8RTO3x4I3ZePheGK0cTzHr9fFq7ggcV/Wd9KoxQD
         hPhLK1bkzU7wqab21DR4VgaxBFb0DfrVClZ32cvVoPZ0slWRDoi/01BoPFgk94hmx7+h
         Y1gsbJxczmrEmwEYnTzcaLfQxcjxIiv+n3z5HS/rLDUU8hqNL/zMg2cFkIy1X89Vg/H4
         PwiVQwm2Tv4c6CA9MLCRw47HwdN2JOdBtUNVkiGQkGpGStHl2d/4lORu8OYMwoPfTz9l
         qSFVK2Z4hccEQc150FnjKM2PFefimfaSSZEcKspmsH8ZYuI61QGCOPzEsK3WtVrShpTr
         q7Yg==
X-Gm-Message-State: AB4q+uE/IKLchj1mHvbJ7psRjk2OU1Ray6FQJWH2A2Ej1Uqq15lBXP6+
	0y2h3dqyweltxFQxDaP5VgbzgbuOR3cgnmSJDoQwbgm+9wSaZhYIonlL
X-Gm-Gg: AZFdTZeaFhBucJGg/5DmCPmr6t5ZD1/qwp1G1R13HMoExZbqJ+zaTODuji6ir0rjmDp
	4NgLjUVgcOUs94hOq/g32JQ6btNHThQLwev2QgoqMMZF1NABJ4vmI/xpHmxHETIjLqDCJBGKEys
	uw7V9M2sZqPOogP+uZdlGDlD/gS7b/4eJvfxOsHNdXgwlXL9QwnYYketi58PK1bUMumPP790HAc
	onnzv9pPiiWzkYp9zmOjRlzyIXR7wIZMmXcxahMn5tHFyWWXr7teLvsR1lMJRZBTj+oMEL1Ph7z
	d5ins+RMiafHkkRo54b5WuGvQlZ2tLq4m7FxkDz6Sd+p4BP7QRzZXXigQc/9OUO4eZuFYs7QcOZ
	zuLZnwTRBaAxdh6cUQEyeVo5h+Jb+Nz2cwpKmYWzT4Heczb+neHb1uyCC1UCXR1bSYfXdEsOLes
	F7O5gJr+VKsW8lqt5iweMZz53ry7X0czbsoC/Dm1e2DVKUa/UymTRK2//9yogZzDlekc2dziUZm
	Ye8Pq7ioawCs1hjEvoEpPho4/ii6lNp/yQHgauNPZGSuyvQArQs9nlVqYomYTk2hfgEWNk5qtgU
	PK2WrmOx4ZQhC+yTJjBhPCCC12L8jSvQikdK55B/Jpy1BMvA16sLq7koypIsXIcRx6SMRkwGHIY
	G05V8Ew==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr510822865e9.29.1798883614134;
        Sat, 02 Jan 2027 01:53:34 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:32 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:30 +0300
Subject: [PATCH v3 4/6] dt-bindings: usb: dwc2: Add ZTE zx297520v3 usb
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-4-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=955;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ptM41UVbKo881XxUHfD+HDMny3+TyrzzHp7I+G6xmeU=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1Xkut5c+HKUogSq4GOLRi06dystG/zGffC
 6BcrC+2aOuJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJHJBAAgiAus3YqaHI6rDldMj68etjiBnOA1M7
 N9Jby7xiugVJSfcaheKYJuaseKVe1YRkN8fHccOcVethcbyGi4bWdkxSAbxKRYEKxmwA440cL0z
 f197gDgL74V8iLMgtME92LCszDR2zClbrZjyLmgXSu7wxdbEk+pYuUj72NmVoepzyJ26TLZeb7N
 sd57HGJXGnEaY6wCgTxl0hzH47B+d2FXjJTeYP7r/E6Y9da/fgoJEj6VNuUb5GZJyFqn3hqQxKT
 +XZz0nFbS/YImkBfoF5xVSnNk28583NYZz1jUcTQiq2qyNU84lFxwNEWyzKPwBXERx8Fh2dX+xz
 bCX9/KDKCAZ3+xgRx8BEZTrrYJPTPYIKNTpaw4v4NSNPz8cue+Gyy9mix/kJrX3VFuaHV+Nk+/0
 zC/xGCCuORBFArZB6vpKcHMJ02STa4Xl8oZQY9DaXYrl2Z/WSJfHuwrkOjexlkpszoeQf/L/1uv
 PPF1prNjoflGYtn6KsFy/ml0ml2dXA1OmffMsb29Vx4uTCz3QNPZ/mnPWbVkqg0F4GGMYv0QkjD
 xjxfLPhq81o5w5/gcN7huBiPtupXgDntYM8UqLVII3lmTtTUwI2nqcTYbuvVm95SeYmeFzNRPKc
 pqBBmRvi5ociEG/myHw4IMk71SsBCFYUgGMhhu/Cn6d2iGl5/yn4=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015337_072380_91EC882B 
X-CRM114-Status: GOOD (  10.11  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The zx297520v3 SoC uses a DWC2 USB controller. No particular quirks are
known at this point, so the fallback will match to the dwc2 driver. This
specific .compatible is added in line with the writing-bindings
guidelines for possible future quirks.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 Documentation/devicetree/bindings/usb/dwc2.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/dwc2.yaml b/Documentation/devicetree/bindings/usb/dwc2.yaml
index 3b4763f476ea..74ca53bdcf4b 100644
--- a/Documentation/devicetree/bindings/usb/dwc2.yaml
+++ b/Documentation/devicetree/bindings/usb/dwc2.yaml
@@ -70,6 +70,9 @@ properties:
           - const: snps,dwc2
       - const: samsung,s3c6400-hsotg
       - const: intel,socfpga-agilex-hsotg
+      - items:
+          - const: zte,zx297520v3-usb
+          - const: snps,dwc2
 
   reg:
     maxItems: 1

-- 
2.56.1


