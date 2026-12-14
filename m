Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FD2606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lC3SDPXR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgTK0Q5Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=; b=lC3SDPXRbhOrvT
	rzuGlebBNUA2cZfFQXCQqigNEWb5SqNff76Xzt1TST2UBBfzTnNsWBBWGJ/LfWxuwL7c8cUU34jo7
	F/dqRfoAqPs4LtXjpCqKIyu6EFadQzhJOBsqebzlGepWbSIechebl8tActx+SrmNLUEUiMWhlvHcJ
	+sSP9Ab4UOpqogCRJosPm+UrS2R4kmQVbySlbH3/ihxVQyCxKbZ6rW47l7eJTY0U+RwOHSP5Ng2tu
	GpTHsLc0DunT6QcueUoUKrvnrDwUCqQlxiYHyh0fKvrk+V0hN2f0PTNtANk98kdE0rdHRTDqMnpEO
	0JfM3gCpHU1c/fpCOf6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWU-00000005zQX-3mp1;
	Mon, 14 Dec 2026 02:10:42 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWC-00000005zFi-0h94
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:25 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-862aca1ed4dso1048255a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214223; x=1797819023; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=VgTK0Q5QokgUyYakNG8rj7uO92+pQQe2u83IhSVbvsEV6Z5z5vfKyJSYhTpttdFDTg
         F8PMb/3zBDkGM3W4hBA02A4w/5FSFxVb8XICUIrR2jaofVwx+QGKtxrZXSgfs7S6Bj2S
         DYc+04guro7ewVmAzB5+3G/FMNuGYRBqG6JNmiIxDEs7bG3BThY7ZgBLjVFN8zC465LA
         4IFvTOoG6a1KjwTYyh3SVIsEuWEidMdwxpFn/JCvgJKrls39ZnuoAZOYzA2QlHXgfsf5
         FvHvf0PC4LcUu6d2fpwhBpM7Q1WE42b+7aIDjXwPiUABIhidVpNTJ/nsrc1cKRkRwirj
         WlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214223; x=1797819023;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZsbk3xOvx+GQvvseP+evYUJ2depU+zJGaLq/I2E8Y=;
        b=LUFay1Mc5YLpxayufm97swfDIKAmO7JX3KtntAanGWuDYdukPNr58Go4D2GCuDQT3L
         BR9XSGK8qnlu7cAYU7DtUYr1hzATUVtymlkoalmkS92QYEX+yrTm9ITSHihe598Rcm1Q
         GED3jBrmKMkAVP/gucdkErj6F4hOO+QUT6C9wACU9TYVnv/FCOw5XWfZ6tDmG7cPqTiy
         iw+TUs+Xzhb0slmLudKOZN+WR4s/heHugFkINb9BpC5IqCubWPh5w+9TqTHiuyONEK13
         D3KE3o9+0+ECd/T2eK0uG9QNpfPa1xw1jEr3gajmsbGI7a0gSUbXf7wEeW9emvYD5Kpv
         q/iw==
X-Forwarded-Encrypted: i=1; AL+hErECGtjsY/TLeYKb/RTw2zxF/5lv3vQlsPT6oWMRTIF7miM6jlcxHiQelaqzxyvUIo4fZAqPk+uy12kYXiyoFdtp@lists.infradead.org
X-Gm-Message-State: APuU4Z+4Bel4xR9nWidx+/NTXXrNdKxLeaEmDjMovPaJqTyC17jI3F1A
	PknKBR97cmMEh7RUL5JGr0VZx8T/XT1y6GOsVo0Pjl2VtWmf9qXdnZJ7afI7sg+w/no=
X-Gm-Gg: AZFdTZel0bTgXLWqZP22WkJ5GgO6eINfrwW4lS8hPVwYpvaTXUZvmNQqgBoZT/nmn8R
	B89wub6Mrq4/goxS4SSZePYcUX9Vro6hrTuTUWxAw801Z9bUuf916YsJBYTJCin9Eqif6KNx9En
	c7zl26CCdS3ZAfJZY+jOZCc4B/WvSXfHMAQNCaYNT2POK5UAvYlYFl6Q2B/M69zUJjNjijNP8Hq
	w8p97GKYBIG3SRgzLUli/YDN8Ug3K+CswVWaa30PvjP31A2o+JYCEuv4YudliekTIwFBgsjAdkE
	k7urCv12DPIUpsGKrL8kXRF9yzGJDw2KOnMqGJy7MsK4KxEgg1xOSxWmJySgsYnxIzMduhtBUru
	nyYSPbWBGNHrjOJNj1eReH5caZ4tmtl7cW0Rz4Qxs30fw//iOF+ZlXGJIjNZXqWYKibvJ7O2BwW
	rfg7UxN/ZyjOhh+oy+KHusqiXhH7mD88SqAA+Ulb+QMGjr1A0cJXW7FtnTNAR+EOu5WqsRvv10v
	SbZbGNr39Oj08PiNtWIGoPSdbkH82z77uACFWBVvSHIS9gW1dffLSA+DE/Ag6T/K6QLZHpYWxWK
	gqSpUPAvo4Kkp4mqjqr2AMWsOAqTlmMHaPknv3UDcXP72JQBN9YGJIcPnFnbtaIzI0OPkBBk3mi
	LupjC3UyNk8IwBhNmiTnwgEOeWuiBjw==
X-Received: by 2002:a05:6820:2903:b0:71c:58fc:2a83 with SMTP id 006d021491bc7-71c5fbc2110mr5669252eaf.17.1797214223079;
        Sun, 13 Dec 2026 18:10:23 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4304905a34.11.2026.12.13.18.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:22 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Ben Levinsky <ben.levinsky@amd.com>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	michal.simek@amd.com,
	tanmay.shah@amd.com,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/4] Add AMD PL Mailbox and RPMsg support for the AMD BRAM remoteproc
Date: Sun, 13 Dec 2026 21:10:19 -0500
Message-ID: <20261214021019.2367551-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203175731.661503-1-ben.levinsky@amd.com>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181024_230214_DC44FAA5 
X-CRM114-Status: UNSURE (   6.42  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to for-next branch, thanks.

[1/4] dt-bindings: mailbox: Add AMD PL Mailbox IP
      commit: 7e476485a652
[2/4] mailbox: Add AMD PL Mailbox soft IP controller
      commit: 002eaebc5cbd

Best regards,
Jassi

