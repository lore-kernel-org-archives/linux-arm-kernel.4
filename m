Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30930606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 07:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cxd2zdfg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHD4OPgd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=; b=cxd2zdfgnbaHx3
	dtAVpEt4oCqr4t3vm5sHQBR2VtgWb6y7BrUhnXOfSRM8FBlrHdUByYmyOxhEWVOtsPA19UZAxnhvG
	9zQ1HrTGBB9OCZI2Tor9ELQMa44mAIB9UQ2ZQ3DIY73CofhJVrFi0nQ2gPZLW3siEjSpjO2PYK6ZL
	s2Z+fcuycuPqIYwJC4C1sJAHyqRbJHaDo8I3dHfKAm+HPGdo4wiqeJCGRSG/HyTF89qMEJDkkwX12
	KPFvkbeGFOxBZh9UvdEkMgcxNWjUmNsBXn3bY89jVpjxUVJiapcdm3iR9/GS5HvvAxv8JukONQhtH
	LC9QyjJSg56NJd3GcPrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5iu-0000000FvWf-0P1k;
	Thu, 17 Dec 2026 07:16:20 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5ir-0000000FvVc-18m2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 07:16:18 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso3866895e9.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 23:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491775; x=1798096575; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=cHD4OPgdtLcV92g+zrnFhLEdeyn+647fs6AVKCvGUR2zxO3LEtwTtSOFgJffotlGmH
         EFC9e6OAEYemu4C2Qe9J/Jns6z8qbekYWX6wqkbfoNNZt561GVRwUcgrKivqxPU5wPtm
         ZfKu7Dlsf5Cg23jynphkX3ntdhezj5BmmZ4Vi+5klK5BR1nIipt2LxMQR3BG/oPbcPHl
         eX37193K4i7T+3tOVP2hGVs3R14jxkC0XfJbF+K+6dQtqHcpC2dDh8Aih669cmZS3X0R
         n0Jd1JXA0FIFZBLoQfivaORVE4UBCsFFiEvyA/vIgas/iHSR+eUcgmubV5g/RF4Cu5of
         mdAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491775; x=1798096575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=qxHJIrixZpAFJBe5sIaUOCoJCNwM/E8DyPnVjKe3BOaQRpKbde4hs0xuQYpQSinVIv
         sVuDdFuuShwgEX3Q152phtbwuja7jSFBtY0ZY1XCzsobQ1Ai88jF+XmgbI5b5vDRrd4x
         9q91o81kXUo5jxbupDgKy0K5COR4kyTjtU8HWlN9AFgN8rGKyoH8iwaPn4fq8ghVvUSm
         lquxx8JN/5c7b1g+0dXIwYdVUrj+r2k5RFFiWQ6itBQgx5h6Vt20b/5VEvxbvvgN6kC+
         4hP7UryxkYordcSI+EWRnhpBnOrXumIGckmpgI3dt8QTQNhNQGO/X2EM/nLHTMDou0Lk
         yYLg==
X-Forwarded-Encrypted: i=1; AL+hErGcdM4jNyUs2lRh3WR5HsUQV17SEaRrpjH9q6iOCSnGShVI8GGteKUQlL6S1yJJuhZeBPXRnOW5lajnjH3cfCr1@lists.infradead.org
X-Gm-Message-State: AB4q+uGZKJN87MsaMR7YFPmQyawkHM9SJy7qfaUVsuUHP8zc+gdQKvQh
	oAQdXrSaOsOxd2+UsYiJi+yb50Rb2SamTI3k2hPpO8M7bD9YaKS72U5+
X-Gm-Gg: AZFdTZcoVpgsjhVyp+QwakkRi0brEmtZFDyEW8XRabj33QxN4mtxzBCx6rpAFbDoIKd
	04idCRtORGFnCNOulkOqarqnhAwrUIkePHk/NjK4JJrOykO4kfG329EdzSZQ561GDmQvtxUL7ix
	x5Cf/fbyTozxLXiJocaRhdDx42r3Od3uMvr807aPtK+aYPnZJov1WZU/5TT9eQmprn2z3BeC4YQ
	MSrHz6T8kmxJu8mQqIhKt95bJbbcA3cmoExJ+7+VfKfIihoi6OCeADfVuu1owNsdcththoT+uJu
	9pBkFOgLm5e758L2ybjdQV2D/ssrztpgNhsUfTvz9U6pjbpSlkF33SJU3nXEmfjYnSxualeQ2Xz
	B96Uaa2uIk4FgQMz3vh8HNP1MYJ29GrDwnzFPC3EkXr+HPMZ4wuSOJjThaMOGeJYdYpK/t2bhEN
	t7Ultt0Hm8VaWbyCQ+44XWYXUA7QwE2LcIRjxRonL5HTZl10OAACjB/28Mkzg4KTd2y6844dv6x
	cW2HbZkD3ztPbD/QeTeQNIRvRTs++GvrrOE04Ms6fqOvcz1AkFNyOinE2sSFla/IgrbFGFJPBE0
	zMQZjMNxMVfPtxAOnWO/kORw0nr/MH4l8HheuweqtAdh4jJaDF3zDvtxEFBNq3s=
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr14416865e9.8.1797491774768;
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm195157305e9.14.2026.12.16.23.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org
Cc: lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	lee@kernel.org,
	u.kleine-koenig@baylibre.com,
	ansuelsmth@gmail.com,
	mikhail.kshevetskiy@iopsys.eu,
	benjamin.larsson@genexis.eu,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Thu, 17 Dec 2026 15:16:06 +0800
Message-ID: <20261217071606.366715-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216092244.125599-1-shanshanzhang711@gmail.com>
References: <20261216092244.125599-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_231617_331846_4E9E8BCB 
X-CRM114-Status: GOOD (  10.15  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus, hi all,

Sorry about my previous replies. I used an AI tool to help me
organize my English, and the replies ended up sounding rather
robotic. I also didn't give enough thought to the architectural
questions you raised.

I'm sorry for sending duplicate emails as well. That was a mistake
on my side.

I've decided to withdraw this patch. Please drop all versions
from your queues.

I originally found this issue with our static checker. I don't
have an EN7581 board, and without hardware to test on, I don't
think I can properly address the probe ordering and device
dependency issues or justify broader changes to syscon or the
driver core.

I'd still like to leave the original finding here in case it is
useful to the Airoha maintainers.

The EN7581 pinctrl driver obtains its regmap from the parent
syscon node through device_node_to_regmap(). If the generic
syscon regmap is used, its spinlock_t becomes a sleeping lock
on PREEMPT_RT. The GPIO irq_chip callbacks can access this
regmap while the raw IRQ descriptor lock is held.

The potential locking issue reported by our checker is:

  raw desc->lock
    -> airoha_irq_unmask() / airoha_irq_mask() / airoha_irq_ack()
      -> regmap access
        -> generic syscon regmap lock (spinlock_t)

This is a static analysis finding only. I haven't reproduced it
on hardware and don't have a runtime stack trace.

Thanks for taking the time to review my patches. I've learned
from your comments, and I'll be more careful with future
submissions.

Best regards,
ShanShanZhang

