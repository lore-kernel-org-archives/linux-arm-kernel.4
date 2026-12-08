Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D35606A681
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0bjXwWIS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz2bhJPZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=; b=0bjXwWISjINLjv
	a1Th5nKP47cvLdcngc3qHsUwt7jufYLwhoe++LgQv9/IO3XGgO6P7e/IDIoLXWjmKhxPHCxgfmFgc
	3kak5t6p0uBF5V2IOQUaeJDu2PABvZ2TuT6ptEu0R8y8tzvjb9ziyQES/c4Ra3eCx4DjcWRVgyczX
	uk/cdmMh4ymwPq9BpBtA0QAIex5iz6cnJ1kwjdnZ+Xs/2U8xNmdAPolWEI3CG/Qw3RyTu+tThJfMI
	r/BbpSc6M+ka4ABMLNWFLGklPwL3J/ZrL2AkGSLmRXHsbqjmOD4P/V6xrpuLOleNPIhEjnf8mTWEV
	bkAiEx2OOri0ZhhJTt8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXm-00000009k8V-2kQq;
	Tue, 08 Dec 2026 16:59:58 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXj-00000009k5L-0w3O
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:59:57 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-385c497bf94so5326629eec.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749194; x=1797353994; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=rz2bhJPZIk+T62aelZy4K/hkq021QOPbrEQVrY7fgIXqr2QQjbZUpUIXRheHZCDLPO
         xr75qL7o3CxRQF70UGVJ/vSVIbzue03NYEXNleJhpNxUS9wgbqVcppJT7mDFpEdulq2v
         Lv30J4RPORctc8MY8qIiMUEoMZ5nqhek3Woili9hEGLIpw2DVGDK+Vp2buykMaDoCxrQ
         eW2CH5UxDf5duoLE6W2/NS+Cq9g3pomQFNFkwHuU3fUw5WRf+pvtZgjVs6AAf6NQrv9t
         0unNM2IZK3GhJE56Ueo1s680/FCKa5VzcDNQxVcFiQiZZz9lk1uTAHHKnkAS/bkOtfNe
         D5ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749194; x=1797353994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCpfOPcUzDh6ywF+H25fyGWgsbhJUUAJ0DErlO9FAWE=;
        b=GwSQg2/MLPc99DUfosxR4/Z7BaIeMWTXljrzkRXLtAIVfjZReiROP0MIKoZA/fGeg5
         GLlddORL0QuJGi5duX/tQHA2YZZ7bthFENi57oSSPsxV36+gMgm60gB1UhOG04uIR7SQ
         5Wh607my3bNm4Kki8cxFfMLTcF9mU431rq4TvgsCzR9vqr9EfRn+MoON9x1wEMzphBJA
         HiwLE58JgH/ck8eUogyycp2uZj3gfGkfPMCptoe6dIPbSYfO/Rqr25IEbB6zq9pLRoYg
         vwZt8kQJsVdqT/rXaADDrTmeTuWWYbSryt8jw5EWji4wsY4eIprUT5e5YWWuv4xrkxYh
         1Plw==
X-Forwarded-Encrypted: i=1; AL+hErGZLNfrHzndydA6YfvyHtaUyta8VbVcOqN8yS/1wK3Ttu+wY0U+Ef6OVoqlB1XHlLk1vw28d5ET1unXlw/iJBrf@lists.infradead.org
X-Gm-Message-State: AB4q+uHYOyR9K3O3AzPF/9+BAy/pCrJFlVMxHnYyCtgKTdX9+4N0rswF
	yinuz8OhjIjxv8IrYrjg92fj178xG5uGKgUS7vticaJlNHACp3tNR3tb
X-Gm-Gg: AZFdTZe4weYsqqQWHQmEZG41faWRBQL5sgIvYNEUq243gk1WYLqvoDtQtxIYZP7I47+
	vAwiRiE02TdTmle0L16bBZqOYFKKJWHrXpDKvjDJ+bzWUzr3iytpX02eZoTyxMtizgotpO7VqsW
	BAnGeYhJnGA6GhzpC+CYhCjr1Jr3aVfr1ut9e431wij7YSFx6/kNIWYOnFcoWDHKWMwWATiOZ9W
	oYeHR/qM2P5hwbfL0ztl0EKKb5KNPlQ/5oL45mQ0IGNwvO7BR3xF7lUKujHkrh6+57i7ANSbQTA
	GDzd1ebW2BcitPiO/fAJAvgnjp5npqAbx/4RhdVpvl+RxiioCybQ3g5oHPhdVBNI/BNSo9iB4Kq
	cJIn6WbEaN9UOV/ChcTEUOyxnx3YUwyDOcjyqnn8mRkjhvbttOGmGjZ8PVQ43iRl1DZcKyzTByS
	oH8adF8IViMr1LPypd5UljBTD7mpIoxoirBUtg7qCmio6WjXpKEr9OM/ZlCGzjBENXtBvhVO/Vj
	wiICA2Fvxw0h20Z5rBMmWRoFmzq+5SXURrP3UzpavcAHummOvOylqn60buBP7sxCt9yBk5IzKre
	d2WFCNVFaDxloS2zE8dC/muUgMLrBdQHhSJVasa/pdOibaGjzDmUjX293D5QZymLJRZayYdMAWg
	=
X-Received: by 2002:a05:693c:8641:20b0:387:1be3:2c1b with SMTP id 5a478bee46e88-389bc520f3amr96420eec.15.1796749193579;
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:53 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/4] dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
Date: Tue,  8 Dec 2026 16:59:45 +0000
Message-ID: <20261208165948.1280063-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085955_273761_E23E40FE 
X-CRM114-Status: GOOD (  10.72  )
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

From: Simon Glass <sjg@chromium.org>

Add the compatibles for the general register files of the Rockchip
RV1106: the main GRF, and the per-bank GPIO IOC blocks used by the pin
controller.

Signed-off-by: Simon Glass <sjg@chromium.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Tested-by: Vladislav Leonov <vlad@zlab.su>
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
(no changes since v3)

Changes in v3:
- Use a separate compatible for each GPIO IOC block, since their
  register layouts differ

Changes in v2:
- Drop the grf-cru clock-controller child and use the syscon-only
  group for the main GRF, since the CRU now provides the MMC phase
  clocks
- Use a single gpio-ioc compatible for the per-bank IOC blocks in
  place of the ioc and pmuioc regions

 Documentation/devicetree/bindings/soc/rockchip/grf.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
index e94c83d7c..e9009c219 100644
--- a/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
+++ b/Documentation/devicetree/bindings/soc/rockchip/grf.yaml
@@ -65,6 +65,12 @@ properties:
               - rockchip,rk3588-vo1-grf
               - rockchip,rk3588-vop-grf
               - rockchip,rv1103b-ioc
+              - rockchip,rv1106-gpio0-ioc
+              - rockchip,rv1106-gpio1-ioc
+              - rockchip,rv1106-gpio2-ioc
+              - rockchip,rv1106-gpio3-ioc
+              - rockchip,rv1106-gpio4-ioc
+              - rockchip,rv1106-grf
               - rockchip,rv1108-usbgrf
           - const: syscon
       - items:
-- 
2.56.1


