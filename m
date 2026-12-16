Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A9F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 20:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SC7lditx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLVfPatQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=; b=SC7lditxxKgdAQ
	xlk+qtYhcs6cvbSim5rArPsTZNLL625qWprs6oCcHHT5dQXHAJF/KdGrSsg3hcStgROcfnm8K+19h
	PtmEtN6QKuTo0J8nJ3XR5DFyApOoVDgAd0FnQRrvL+CdeZEsWWV1+ajtd5VD1RfJfFFg73ST6WSay
	Zi4ni73BUVXxOJxKtL7pi0C4ue0znFHahhV8EOQyxCvLzSBhIqoN8iMUCN3ZZnZhL7OZO5wPFmUsC
	9GhuNWvJl1imjN2UfEPSn17nheQVzlKTlj8/TcGiyITcSRXzEdVkMwmVHHxMQTV/7EMY4hvlnZe6E
	QCFXqOQmQvkrFt8Id2wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvf6-0000000F6BG-0niq;
	Wed, 16 Dec 2026 20:31:44 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvee-0000000F68t-26Y9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 20:31:33 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so11872666b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453074; x=1798057874; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
        b=JLVfPatQ6v/FMj30D3cNlKYnoIq2GhZHkpujylJfAtbg1WzuG2aJsmLrOvYIg3FLjG
         w2FvfpwvucbYAm92E/7aR9Bu14nECJsAiiDO+YOtt93pm6fxedeRdib9wxRVw5MI3VBt
         3tz3tOPzbF1kmTPnG6rKlDBGinur+EsEW+uIyT8nRyshZLcF0oY+TJz/tc+Yi0kSk32U
         aPXAvcr+kPEzyiXFYOb/YLAhFoeW/KuDHZkafMzRpK+SND4+A/J+lI9XjdtAeRnt911j
         qeIOsiro+PlMjYInq7rdFDnxgxGXUD+zvwWpjurjT40FtbGinsa/gkZZ4QHQicGI7Uay
         l8kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453074; x=1798057874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
        b=kMqiEL5ILkUG4PfTu8erh2rEbSp7dJsRd+5/kP+ciqyoZB6f2wMKEtpEM0Njco5kAd
         19MFnPW+g1QEf/i99TSZJbYV6PT/f0mQrfVMhvalnfrG5XCN1vQdrRCRww+geU9dXoGO
         GAYB4tIA2babBqU8y0d1HIAvpDZyWNEse0Lhvot5owYnyU0WpoLNom0ClZPyRYsaB5J6
         EW43IvJqWQGP0PiGKejCZIf0KSPHlB/7jZUaxLNgV3mDa2iZi4/0cNXMAl4r/XR5A9AZ
         HjUjt5W0p9x9O4rZyxm/dwlKEpH8386hqO8s+430/th4uNryaQFaFhLqfefzaUR0iEMf
         lK7w==
X-Gm-Message-State: AB4q+uGaArR0m1KWDt5m+ZuHROt7s//9CrpALYyyjJFC3wKPip23QHJa
	QG1naYqGdj+I4Yup0AaxGNBw/U8G7c2aqX1uCzPBqoFQIaI8yHxdQAEv
X-Gm-Gg: AZFdTZfYXLp1vFeUECrwJjByL2qrjpDtn84GD7+lB8KwxoFkaHFjrZ9xxiLUR4P/zIG
	xGQ3k8lLkzP44i3aAQqQxbkp+oVqfmjA28dQJ49C/NF9GBHpcQBp4m5y1v4mbT9hmKH/athu0ap
	TzqpRb08HQI+hEsSQRnBTfxvdkrL+eG/PtzVfQnVSU7KAL7qwrCQd4w46sl3wypvZwJxHAVBt6O
	nx1nEbIZWqqaf07EKRM7yjE8J6utoY409Xr4Rv9VPZXOYajrQGkhADcRjJF3EgAnbq2ioGsZPTc
	3aVhkp1Zw+IxhBstWj197Z8o2mvnLXel7YQwRN8X3pfsyl1hMNqMskRlZq4el9Qayjx0NuCBn5l
	1kdmHcW2hTd3bMDmlYfy9WdhHMztZFei5SFxj8Gnp0f5TzkvGvVB/pta8adFFztKN4/b9bH6hKE
	Pb7wpK/C9uRpBBpqwi7rP5v4oaF7UJ+szcPUMyFw4057Ng6pH4/Z8mwk4zt2MQlTq/H2KELqkVp
	wEeFXFoao+HnH8C9LgyhQgNCoolZJQ/9OuskwAiPMGzyi+DQoGZc52FpmyPdTr5ZLVZzNTl/9iV
	gZVP24LsxIgUAI87QDJ3oMjk+QqqcS//Q+6U+TE4nQ4Go+S1
X-Received: by 2002:a17:907:86a1:b0:c52:bdbc:5860 with SMTP id a640c23a62f3a-c566e3f225amr374913266b.12.1797453073625;
        Wed, 16 Dec 2026 12:31:13 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1201sm107836466b.31.2026.12.16.12.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:31:13 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed, 16 Dec 2026 21:31:05 +0100
Message-ID: <20261216203107.123295-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com> <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_123119_798538_2B4FC78E 
X-CRM114-Status: GOOD (  12.00  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

On Wed, Dec 16, 2026 at 10:24:19AM +0100, Linus Walleij wrote:
> Have you looked into extending my patches for the MFD PMC/PMB
> controller to also cover the BCM6755? No hurries but it might be the
> next natural step.

Thanks for the review!

Not yet, and I should have looked earlier. Yesterday I sent a series
that adds the BCM47622 WLAN power domains to the old bcm-pmb driver,
with its own PMC3 keyhole access [1]. Your bcmbca-pmb already does
this, so I withdraw that series and add the BCM47622 to your driver
instead. First the two WLAN domains, the WLAN driver needs them. I
will send it after the merge window, on top of Lee's branch.

[1] https://lore.kernel.org/r/20261215223856.177803-1-wafgo01@gmail.com

Wadim

