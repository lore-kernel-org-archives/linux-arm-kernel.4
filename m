Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6E5606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1S00ciJL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVKzBRJu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=; b=1S00ciJLvEHTrb
	RitZfYAXxWBhMvkWq2dx2h9S7oF+u6AYID/aJHNtRB15dFfddZyHGa26Nv96K8CYCYDtGKxnXhOxk
	hMtB/rz+2sxbHy4o4ti6PC5aduujvq33p6CzODZdq21MBggy3UKwdCbk0FXvZYE7bTdPPdCvPMger
	Ty+J3tXj5MRBr5pHJ/6yQmCLwxI7RWq1cPXROM4RLlI39ftbGDI/YIxe+lNzwQzM/fJyh8jbf70Dx
	reQ3xMP2JF4RWekLNePl7gO973zHgTrm1lSdM3nNXEFOUi8APvPJB8JdUscu8JUCICXv3dul0iOdb
	8ccczdfKHmnQrUU+CdzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagQ6-00000007UCR-2JPO;
	Mon, 07 Dec 2026 21:38:50 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagPv-00000007UAQ-2WET
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:38:49 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2125882f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679517; x=1797284317; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
        b=DVKzBRJubKq7OPX5widxPxcvrCd35Ez83ORHD9DFsOjmu7DvZFQbBrw63lo89QoBWi
         LDG+DMFjy7fhnZnNXXqy9vbEuCuMqywS5iUHCU/iFDveW0xZW2w5OrDLWenruN3VQ/9z
         f3Q2BNspAHVoy5/HCgVAuWgUZsiXq8F5hYVyu02xnIARvZEdk1kwvZRaOCSaJyVe1Qrh
         ieHAGX4OcUZIlAB+O9G79zawAgjFFTLvZ38x4jXYlE+DZp7MaLGBMFwXKsj1X2koCvvE
         4UJJQWQ9vJl+d5P3/wgRPnWUBbicoVRL3CTD4PR5qyMu4dgfNzBjMY3WkO2iYIgQg98B
         wQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679517; x=1797284317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LauMUM2RoTDk4QlaSBMXxG4wesgBYMLoHB9ACClq6Kc=;
        b=TEoZnTlYMvEEtD5/wnuuRtP6+hUSlTzAh3Xk2L094Y4c+OG7ui96DaZTDrmajnDDAd
         /f2coVeR24aKhJzejHiH3UiEryhSP9V04yw3oCYAj4el17hh17Yo93v+yPZlPXoaPtzZ
         GZoobMLoR2mvhjOIv1rFOvvjwTrSXitYBFe3aXWXT/S8vbUhZk64oBSET32rjBpWMr0q
         TsGq8Vgda9CdySkWnnXIbRHFS5wQWjjlSxCCHk+X7L2um3FaDS2tQhKu9+ZAQtGhJMqY
         5dTZcoPYGYq6IX7DrBTXHrNKmiVcPGiimUc+pXbh7kujeYD3iCAHfmY24qCxRGgbqSzk
         EMzw==
X-Gm-Message-State: AB4q+uHgUEBoQhRcoE4uARWWPELqcYgvwZUGOyQxpWTFD2Wdfkjzfyjm
	q4HhgnWA1FT1fTH5YCqKptQx2XzxCTs1msRG/Hkn3PRoklNb7dhN2A1n
X-Gm-Gg: AZFdTZeYcLukKTvIsGmd7bxgRWMIW4QSmZNOw6YfrrTqeH+GbpZsjwWlLzTzSvZKQDy
	cUYh5hoPO1QWPf0/HjdqGhrBSH7D2YKUnt9C85scEAj3t8z+3j4MfdqD8lo3x5p/5r6M8FielHw
	ucjy4KH2g1Z3x0k6FzTiXk2JD7sIWZDfBdBfe2+z6D2htBVweVn5M8Fu4waEVrPjNer9A1b5dwq
	azfLbBij6hgTrYp39yGreVtaVaJG5rDwaHQQmISNNr+XMH7L7revwc8UywA5qeB+8WPw+9/rAJR
	q3axOMxpTOF3waJVdd1beQsRxwWv7SOzBfScMgV1cGlr3Ygfh69MF0kkR6aUPujfn9JmlM7XM+3
	2lNaTenHrYCvhQkIjhUhTjh9UO8CdaqaEGXSQeyKcTtMTRYetmk9IbUsLZfou6zE5sH2aM3jFiU
	jfwmkQ8vfWehG4UWr/432S4o2scInq0e4GPl9+p7JosFGot5+cNVMDcz2j7wkLcmezyk47+gMaX
	+vOn6CGEBUs+e4SvkIaN3l4tovUWz1wz/LZ08CtZ9L1jyMmCvzOGMkv1OdITwYnJQ3jczMjsxLG
	dhWk1B3UTGFujPSchZwjR5RIuXrtLjBst8qBJer3FvV5aVUayn6IMJuWVX2VsxC2QHeEgROIxg=
	=
X-Received: by 2002:a05:6000:2c04:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4d1ea4b377emr24447341f8f.22.1796679516630;
        Mon, 07 Dec 2026 13:38:36 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm27663040f8f.36.2026.12.07.13.38.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:38:36 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Mon,  7 Dec 2026 22:38:27 +0100
Message-ID: <20261207213829.42977-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com> <20261207-mystified-vagrancy-be5d5e57ec1b@spud>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_133840_093884_7D144BE3 
X-CRM114-Status: GOOD (  10.27  )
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

Hi Conor,

On Mon, Dec 07, 2026 at 08:17:39PM +0000, Conor Dooley wrote:
> If only this device has the reboot, then the schema should conditionally
> only allow it for this device.

I will drop the reboot node in v3. Linus pointed out that the bcm7038
watchdog already does the restart, so the patch will only add the
compatible.

Thanks,
Wadim

