Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1248B606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NDp3UWGV;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQ+y5tji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=; b=NDp3UWGVOygSWyqox0ogzaeCwM
	Uz7UJIzyw3YK6oK1VRbD8U2FK9jLZTRfcvW3bmxGbRvLWjUawC4QuWJ/KR/EO3FBM/PC4jdBAv9U9
	nKt2nVjEROh4eb+/w+tU9C7CnBj340kefqnrimYlCkWAhWhewMJQRBuP65bocj6UxIpGxVudB8TAv
	7XPMhtyPC3pki4d2JgkwSLLeoWG+R6L0UI/lQOCaxK1KIN4Ebsjq82qFGaZ53icvMbcjE7xvsubJq
	RvXffDSGzcCBDPlmavaLcjgo4IsomL9b9JngWHjzFmsNWxTgZshJ2wVf+KiJZcasR7spxOgGCoieo
	S5xjC+rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfJ-0000000Ejgi-2waX;
	Wed, 16 Dec 2026 18:23:49 +0000
Received: from mail-dy1-x1347.google.com ([2607:f8b0:4864:20::1347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtfD-0000000EjdM-0MK2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:23:44 +0000
Received: by mail-dy1-x1347.google.com with SMTP id 5a478bee46e88-38a4824d836so4485859eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 10:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445422; x=1798050222; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=MQ+y5tjiZLFlBZEaUW9WeA6Y7o/G+/X5n6nAt4ntbXDA1au1FktJQooRfO7N2O+EZL
         roMVZnUwRYpiqNZ0U6n9LNU+03xAbLX49gnAJZ4GV163O8ubAl7KRWVSVHcD1Mlto/lP
         FJRpZeuDYvCvVNBMdY6vqIbYP4qC3yTaw5oE2pictd5lD6D2AotC1+jc8BqKHu8KI6CK
         FQ+yoWOmDuEC6VewNMiMIMbOg58VDZ26XercZPc/Eso2xryoBlgL4gh4ffxn01hrusxd
         +EuvuXAtmQN7Q7x8kVdU+iKDZCmjE203c176c10yhcC/mVWKVG+FnGyki5NN3rgCiElQ
         umzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445422; x=1798050222;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=SkpqLDVSFeJZhcqRagkuuBkS0F8eo3FxRtu1l6XKYIL393x37OqTV3dPEjUE7TzGwu
         +9kmQrxDdvNWbylPsDZi7IKhjCsavrXK8t8oDXDUEaPtz3hSLAr+W/uoYI0+t4sGVMCC
         olVbNKiKZWgzy+k/z6CQr9JXgGW5WEfSXzMkx83fV/w4s7AOAp6kFnZDpJM2E2p+bOr0
         CAfi2FeiBMlaElB0bcEDpmS1LoPnxat4RbgP3CyRMJ+aMC9oL1ppPwBBudH+MFpOPRfg
         t0uFx1LsDn166PfQmeRszO+xJwdHTczoUPxYsqTMKfTWlWPDaOKtZI0Tc+jkqQ9D+1gu
         HZqw==
X-Gm-Message-State: AB4q+uFfipZ2dsNtZ9EGOLtK0Q2bdgTiN+5sWrv0orUDYc8le7fF4u+h
	ldWMzECpi85L/BmEGXWPvr7s8rdw2y/XGt4DqWoJ+wwF5yOthy0oc+wfnd6aQWkRb5MKtgXtkiJ
	IwCF0baSLvg==
X-Received: from dycaq7.prod.google.com ([2002:a05:7301:7e07:b0:389:c27a:e557])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6c20:b0:376:6530:248f
 with SMTP id 5a478bee46e88-38a60d2c14bmr2027781eec.24.1797445421453; Wed, 16
 Dec 2026 10:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:35 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-4-mrungta@google.com>
Subject: [PATCH v5 3/5] genirq: Export NMI APIs for qcom-wdt
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_102343_125412_551D5D5D 
X-CRM114-Status: GOOD (  10.65  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-28.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, request_nmi() and enable_nmi() are restricted to built-in
kernel code because they are not exported.

Export request_nmi() with EXPORT_SYMBOL_FOR_MODULES() restricted to the
qcom-wdt module so only explicitly allowlisted modules can promote an
interrupt to an NMI. Export enable_nmi() with EXPORT_SYMBOL_GPL(), as it
is a thin wrapper around the already-exported enable_irq() and cannot be
used to enable an NMI without request_nmi().

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 kernel/irq/manage.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index 365cf3bd257..9e7a6b40802 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -834,6 +834,7 @@ void enable_nmi(unsigned int irq)
 {
 	enable_irq(irq);
 }
+EXPORT_SYMBOL_GPL(enable_nmi);
 
 static int set_irq_wake_real(unsigned int irq, unsigned int on)
 {
@@ -2352,6 +2353,7 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 
 	return retval;
 }
+EXPORT_SYMBOL_FOR_MODULES(request_nmi, "qcom-wdt");
 
 void enable_percpu_irq(unsigned int irq, unsigned int type)
 {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


