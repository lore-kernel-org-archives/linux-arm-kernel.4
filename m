Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8921D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 00:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sINpcTtx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8mqCFt4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:
	Message-ID:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=; b=sINpcTtxQ1/mSaZmCBikoj2wcK
	xiHOlLoZwSeP8BwZxb1RTvcjriACqhoXbKGK2POg9E1o6YXhM+76NcMXuYFTkhRxGUBEM2YppZ4DQ
	ibePBs0ecsiOhhL6nKTuaPxucdwIBptQjFO555lY5RhJniG49xkxoRJ4h6CAgZ5Z+L97IUAA93qQi
	edQf2li13E36iq+3s4EgoFZyp2YZJlU6jQuQm7itKW0oAjqsGdemsHireoBsB3Y1l120zMujAvx10
	NUaGvkTXFfH+pPo1QYefnj1LtPG1Xs5Z3xndkw+8Zl2dvwHUQuiCAxE4LKzuvyNzS2wHxvzaxr8dp
	oYDXuchg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXo2-00000009hUf-2OWi;
	Wed, 02 Dec 2026 00:02:42 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXnz-00000009hUI-3o1D
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 00:02:41 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1b5b910c838so2761384c88.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 16:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796169759; x=1796774559; darn=lists.infradead.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
        b=X8mqCFt4+IneHnZbd0u03wTb2P5P7wYqXYARsSMUgjEhDgPsOk1M0EFpC8BYjLl+2s
         PohsIV/exhEFF/Vssu9pPzKz1ya7sMr7oyFUsOsrU5SidT/fLz9cZZaXKIE8rsd/Q2D4
         aQjpYUkMlsiT+3DFyP3+3mSjK2bxrX0VmstKfcZI+Z252E7KzPz8+YB2dzJctJnkvWy3
         wUof5VBQ5TFgd8q1RjzPtXFerFaFs93FNfA4DWdyOOc6rNXwua1EouWBLjuD5YZtTEBS
         mZcMu9k9RuCPjQWnLwSMRArD+L065J+81SgtyLqYfwTKP9VxxIGiebUtFAlW/VRlhl5b
         COWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169759; x=1796774559;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
        b=0cIujmj2fS/OAGXJYDFuLk6ALA0+eaWzskwa1F29AlX5kI2JqjVkm7qsF+yShNnuMP
         12CPzrqlOSbzAfkBIiqvF1ZzHln4rCS4pJLMoxAq1y7StvvCp2sa3754sl9YvjXnSZw5
         Pwf9cKdlPxIHyr8+2rFvepStNDhCsvWr8YxvwvUubCYd1/vx4Xf/ONBYCChsiQJpN9jj
         1FOUu6OgduO9Hb4DR1e5CND3WAfaifXDRuNboNgnqSaofZbYxzWAMpw3OSolEAF1KoPw
         yhJt3trr51ofZ2MNfi0eIBV54aYf3fnfEF7mXtb5xadVx8YpSblqCc1KykRFZJhY3M0p
         +aGw==
X-Forwarded-Encrypted: i=1; AL+hErEZkGKjKahdZk2ZJtRJ5o0TyV4HgxnEata8SAgrsjgLKtVhYAIeH2B0j6QhA1kyNlGSAimPtmwybREbzMvIBPEQ@lists.infradead.org
X-Gm-Message-State: APuU4Z+3F4YS8HuvDPfd2SKtaiGOz12DJ/rImU75PxObMpWTw4l4OjPj
	dkj2KakzcRiiP8GvKOFBZYK+ni6Mvhsl3FWYivkZ5fXsDNEI4FpjECKZ
X-Gm-Gg: AZFdTZdXLmnhQNZlDLmzE/YLyRAplcllfwnFzDVr46lJcWWM7LBhy/++LjoMrcjrVU2
	vkErY1F6DKzwx+uKpHSq0zMZNJuGtvXbICUKp5Ui1cGR4wLXf3brL4uPq/m0oFLq54jlHpXxmQE
	z5ZINGaHg2JBzqT2tA/Fq1zUfA7Q33XjagmxXUDLcyg3dKsuE4jhHDEkwxRKU95bTdbR8a7WbVW
	0IYcwboShM7jFOpmjkHGaotP1THDGH80Fq8oc0ufJdb1UQaCmEc+dpluW5pU20Tzt8yWRygxgdn
	yCS4WF8+QTRp1arlhkqj2SgX+lRK9ubBOGm7C3mQxmaOhFXMAcgZf26ZmD/EmeYzHHk46HK0Qtw
	exZlNN1mYzecN86CMqxj/8rwHPdSNeAM9KFChVQSBlsQimsfB2WtrURFFu2AjobzK6nj8SHg+gH
	+NjvBOSoSkPb4en3IZcNXCQW9tHWu4r1DgJbpPoEjR7EdOR30priqMBsgxo3wW6TbMo+y0c8QRR
	7Crc+8B7bnZlnpiJR0xq8SG3IpTksM0FUCaqZhQmVO0JLj5FQrrnTGuo3Z0ypONYu4O77aIjWaW
	HdqJY0F+vuUS3JPSJ3WCxYhlCT4kPbQycRF7LKXF6Ppp1xcRPmkGaFTIUP2po1uZF+Ek
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr51648768c88.19.1796169758839;
        Tue, 01 Dec 2026 16:02:38 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm138711534c88.14.2026.12.01.16.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:02:38 -0800 (PST)
Date: Tue, 01 Dec 2026 16:02:37 -0800
Message-ID: <6bd80b6677d42da1b5916a57081aa8dc@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	patches@opensource.cirrus.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] ARM: s3c: crag6410-module: software node conversion and cleanups
In-Reply-To: <1499e55b-cc6e-4818-9422-d8939fbc59ff@kernel.org>
References: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com> <325f9e8691d99808ca84e9b1d30a6718@gmail.com> <1499e55b-cc6e-4818-9422-d8939fbc59ff@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_160240_115984_0278DA57 
X-CRM114-Status: GOOD (  11.46  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On Tue, Dec 01, 2026 at 04:53:58AM +0100, Krzysztof Kozlowski wrote:
> I think I dropped them from my queue, because they have Sashiko comments
> which look valid. Did you investigate these reports?

No, I was not on the Sashiko reply list and have not seen them. I will
review the reports and fix the issues.

Thanks.

-- 
Dmitry

