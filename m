Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C886606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lmbuo2E6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8Dx03x+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=; b=Lmbuo2E6D3ZZ412AqReX6lJO+i
	i283zbOmvJYj0/vp/qKEutcsbDrAf9sR1+VCK4NAsY78mYMagJmP89mtAj0/TEB8/6DfKkpM6A0rh
	tYOB9XKA7cgEyvNTibys7yUoWbiY/4m4YwZ2la5qQzU8mlQ8w9GOda10F1K6NymW9tB1tqz5q4/LC
	kNULrfadpn9pSv1Cj9aYexPrX9YVc0L7WBoZA0SOczOtEk4q0wk86jLwLxzlGovrX77om0OfVd8CZ
	VG+ZrTZeBoMlPVgw5EKy2cPAQseqZ2vKgqlx8uGGJOLU2e38oOHX0ghFF18wM/Nb8qsxXV6SaxsF3
	slQrITPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc911-000000024cS-2beP;
	Fri, 11 Dec 2026 22:22:59 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc90z-000000024bo-0BVU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:22:58 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so676134a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:22:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027776; cv=none;
        d=google.com; s=arc-20260327;
        b=n1+WtcK+ZuUxd+GOeXQHAgY5OUJXNPlJKwszJFyQ3vjK/Qq3yuPKip9ZUiyZaX4aG2
         MlnRB3NC4ELuv9WBKG9k6OjoQr8kDw80z9ZhcB+jOk6NKZVT819RxOeiQYJdWSPBBq1c
         Xdaf069CHlnxnqVzD90Dq9audPalXK2B8vbUoNb+LWW4y1b3NpR4msAkgUhamYQEXjDn
         /WkQXl+jiFVOiqq4oYOFzKOevmh9ld4PJcU3kw3ErAyq6AP/6ssDWnZjAeqTCnPMwfb0
         N7J8jG86BQJnVi1baO8w0wXWlA/WfwbziMmuuNOdCvIV11nMuBTwufcuu0Kv7CuDZW9s
         tFgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        fh=6+0bQpwgA+LQOjGw4b4YS7TOpnYj0u2icJwBGVMILoY=;
        b=AxmJR57472DWLybh4Rcjbi5kUd1DCzcvH0yMlRTWNIIkYOQNYIamfF6bKv5sxjcQZM
         plfzWFlYe7VqyMraye+HsUOZ6npp+uJmFlV/6wLqvjzUui6ILmM+eAoqiMQDhCFsE5cK
         kGcZs6/JFodjWYBUbzeHDPvi+Om/bpVWoJHWxVAa+8Y9eeQo05EB9JbkABtlPtRMfivd
         Gu7rxHehMC/YaeJmhZMoum+jUXs7rRBtYU5c3Tbzn+/CQaWwIqqY+dYuX/vYmZkSGMwG
         Chgz76gX8EK6qPLaLaZHqLufedIhxuLXCyBbplq35XgTF3aOjYMJl79EfEB4n94/LM5m
         rADA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027776; x=1797632576; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        b=o8Dx03x+dftWIwnWkhDFtaKF2t7W8O4zPfD/0EtIR11XijlzUxPT/S4KjTnRUULfSd
         F/34FYVddBN/EPQrVC2Inus6+asHYiq2o8L5O+l5S3WI2srLXS60dmOohAO/i5SHlx9r
         J6i51KP0ABzcgbQ6Eezux+4IoICAlEj+fjHtWk1jfB1dzoraZvNBGxLXEsnqhaE1ef58
         OFvVtSw85Rl0F/rtCfeFyJgSnEtf7TElO6z/h5MvK6Iiqoswmgsnj0RnJWvLaGTyTphy
         tAxkJ1TZ4KrRBkAAJO25qBdyW7xvKU3AkvqNwm6AI47SS3wAczH/nFZ1oIUBzwopwdP7
         SyQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027776; x=1797632576;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hScgltg0nQADAAwoqkOTqCHXHCO/aPya7c+9tj+D4LQ=;
        b=Bsx9+IDBMkYwrHlCzKh7bX2FMP1CATQCdfL4jY6IwDhW7yak4f36kisnS0AYE61P/t
         kDVrwZioVUBFUrxuymrr6wBYBFZhLp1/3vyEyPaTJOId3oFtJRDY2aeSDBLNX7hBJ6PZ
         M4zCMhZDVPw/PdV2/2fFdUdNnogyELj8OkuYDmgOArRNyWdnR+Xc3sy5I+f/aqcGjI5O
         GJDy0x0yW/2oZpJyhP+U9isgLGoCtXHy4JZXSKYqm+7nOOWGiqJdTv55WJeewdJ7eLp3
         EsIc45LAWycXqrsgjmkm272Y5RsuWUBA4kiH/V1WDFLbZjtXzbEq1ytlK329I+CjmWwL
         3lUw==
X-Forwarded-Encrypted: i=1; AL+hErFILi5i9hfnwK+qQdPAwg5hLBU6K4TNF6TXth5dTbt8uuEuMV3fF7GtpnaSVw4zt6N9ZLItFMfO0Ty0Fb47RRlv@lists.infradead.org
X-Gm-Message-State: AB4q+uEyVW3V8qlHauoZ30Sdc5jv7cRqR4eyOJrVtPJbzc96d9mm2hfO
	p4ARdK3Nik0rdqa8WLKLFnc4DNIItd+hFCWDjdoP8L0DusrMSQEUBLmexA6V+SmpGmKUIK8jv+n
	V3DtZAFzJQyz2hFFY14LaZlCvdJVa+tU=
X-Gm-Gg: AZFdTZdqkmgqchYEaIxQdbsAUTBX52Saj85ZMXW9i8eYqu8G6gmdGxKoK4kMEm9XmLi
	pCKqnfKIGn9UE1AGCOnlMJABnCGzM7IAdM3pP5JEcMKSgdZfmfly04tBiGez2VnO25lB54vVpZv
	UewE+g24ngLqLI87m432iVLhHnPnEbv5L/zjrpAA/aMBhZnBRDWX8sB1DfaAJfHEebd7esgiYzf
	m/+rPOL7I2ggHINCJNwaOJ4SYmBmPU7DbeptrZZmaC8nh+RgNwCEaO/2B/ykAm5SR3xRElHsPLX
	2LuBzID+v7CcTf2tWVHNkNjHTthDvnvc4oyukDc9fHlUgeemKmRBL8P5eta74ezAp7Lj978anPd
	HGVVqQX6onjK+56uT1sFHLnRVfGRXZMnms0gAp+GdhPQ5W4yH6NiLGyffctesDcK2CVtmWNXr4r
	FWkDDRIfVW74+EwC1oLc+2v6Uq9YrhTuQ5l/KfbdO1vqHvQE7lh+yIvSFx/KmFu9LPV2oN8h0kR
	sExKg==
X-Received: by 2002:a17:90b:3f4c:b0:3ad:7f4d:2839 with SMTP id
 98e67ed59e1d1-3b8dd73a424mr164626a91.14.1797027775806; Fri, 11 Dec 2026
 14:22:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com> <b58743ea-b48e-455b-9768-9d6b2cd883e3@slotpi18m62>
In-Reply-To: <b58743ea-b48e-455b-9768-9d6b2cd883e3@slotpi18m62>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Fri, 11 Dec 2026 23:22:44 +0100
X-Gm-Features: Aa3M54rgomeliz9KN1OJAOwHd4Li5mDQxfXmqd9ICoNlbyGfBeQOG5_v4PgtR28
Message-ID: <CAPSPb=u4nsfMSKJPg6MFRotQ_nbye50iw5b9K4LeAfHRmufx4w@mail.gmail.com>
Subject: Re: [PATCH v4 0/2] arm64: dts: rockchip: fix hdmi on rk3588-h96-max-v58
To: Viktor Oreshkin <imselfish@stek29.rocks>
Cc: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexey Charkov <alchark@gmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_142257_088883_C2349DA3 
X-CRM114-Status: GOOD (  11.31  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Viktor,

On Fri, 11 Dec 2026 at 11:52, Viktor Oreshkin <imselfish@stek29.rocks> wrote:
>
> Tested v4 on my H96 Max V58, on top of v7.3.8 (Armbian edge), in
> place of my pull-up change.
>
> So SCL had only your pull_none override, and SDA stays at the SoC default.
> Removing the Schmitt trigger on SCL alone was enough for my board.
>
> On my 4K monitor, EDID reads reliably, including across hotplug, and
> both 3840x2160@60 and 2560x1440@144 work. HDMI audio (patch 2) still
> works fine in both modes.

Excellent

> So, for both patches:
>
> Tested-by: Viktor Oreshkin <imselfish@stek29.rocks>

Thanks a lot for testing.

best regards,
Joachim Eastwood

