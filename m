Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51461606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 22:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4DoTzaDs;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KNBI+olY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=; b=4DoTzaDsap5SAE
	cquLgcgizfXus3A2g5uOB86I3OTHEvqAeZzQJTB2KuzGBjpbn3dfH3BDHeZDtlMHDWL7803HWHocB
	EY/S2xOclMKltryAxWq/3NJfWWpPW5BYBaYV4r9vBkLQEPhK4lCbxX6dq2BGBOtwcj0xSTjhpjxzl
	iF/5AZJliCBXpm5cCnbzMNkV7gGUDZXTDpmNSBDc/Yjv1r6DhmxANvixMqpq19Hh5+XWhiAkaVdcT
	XcZyu4Z55ZdhxBeUSUCz/npVgdL0UOjNXz2dR6u4J7hSPFPJYYGUViO25zqrqeEqBzS+vSUm2oYtm
	Oj1JFUMTSNnizM3Wk10w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmDt-00000009JkA-2xRE;
	Mon, 21 Dec 2026 22:51:17 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmDk-00000009Ji4-0yy6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 22:51:10 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso76767f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 14:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893465; x=1798498265; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=KNBI+olYf5T+U1LKyPl9tLjgDaFH8nejEbsSu6VKI4n3m//52RyWhf1Mgg0yOC/HuT
         ksRQH9r+uik8MngdjR9iy9xniEvpEC2lqcqRjjVGVcb3wwLon1zZhUqsonLm8sjIqYvp
         Divc9robs16pUvrF6N+b2n754e1PKAXpS5ZRve/dZvsIPJjyS88EGSl+kbEoZi+h21qR
         Bx9n/Cf1KlXmXDyAobDPgTS/ZgY7DXPhBtilhokEJhXfsb8MnbN9FQfiE0V9L89O0cSb
         R9G2BEBvzvOSfBCma0g7tlCPY52rNHcOmQmjKMIyxPNiNd8lXSA0y0R0ttg4uPgc8ha2
         mdWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893465; x=1798498265;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=1XDYH1VeKWsDxGrgDQQciWcAY5vbl/viIpZ7hjyahtfCq/hV/q9r6D5PH6HWj8XuyM
         FjywRTUfRjThsL5110EEboLfs4atiyK6pjXKl84+Y3/kcJRIwJdmB03pmQFlyYRnTFpP
         WHLovhKZ/B9cEs06CSOtpAJ1V3lENAT8nrCt+0P+vAoMwtZOX+HFICIcs3QMJKqFbI8f
         Y6IEe10S9Kvi1tukL8rhpT+clsSWXUNY4AXMIf7S2UMmRrinaVKY9zxisaqU3rRlsxma
         LoCXkAX6akIttXTCqWk7qkpKml7DElwbwhs+pgrMAJHXfAunm5SBXFNqbbogBPKTqeV+
         hi8w==
X-Forwarded-Encrypted: i=1; AL+hErH0ZUVzkIYbRzB6j5xRL/HLCEKhOPHoGuSTMyB1FatJ3JBlLW7CIt1jYU3E+zYmuuB3TLw759XAWJmY+anzaI2F@lists.infradead.org
X-Gm-Message-State: AB4q+uGI4iMfkFqSCVEuqWWJW0+e50Q5GsPxzIXFLv9a3s34d/GvAhQE
	QbGeyYKrSO0VZx5Pi2yVGlCbO5/RN/A1YmKkoO1uZs4YYkotZ8mEM1jHHV/hAD6+OUoZCJXVt0s
	P9DcT
X-Gm-Gg: AZFdTZfk7ST4L3140hkPHLRL4jvxoM3GcUIad/WWd63sXtRXJ7q7IwuJuvQx07I95xE
	DyA3a68H5Z52KtZjauIy7xF7QQyYl9s43RMx0JPse7lUtmtH+IlXCyVNuQpzlJY5+Jleu8ExYOy
	1RDuqK1GdbtsXD8TiH4gEbJsMj9j59C+vtzjanNlCP2nrnRdKgj4Ju8yadDtNUktO4CkFQSQd5y
	tZslW/i+ybhIc84dHORIZZWfc0z+QAx+42IdFuIXlx/MrnrTWOfngfXD7TUxqVp3itpxOBwNqH1
	yidFiA8BEAZR5HiFT9lWE5gkLkrQLhaAGez6yklboBEXpy2YBQG+tVoRCk0nTof0fNfMd9sqUqX
	+GEOdFkZiIWrFtMDPZx2PzaBktkr7bbgMR2Nx5XQFXmk8mAHy7oh/yZVz1DpNQ41WFs4+U86KOm
	nZ6rDXdgkm26WsSh9VGAPFPplC0LLJgOBujQvCqdfoNR6y/CIf/ka0sniA6hm69HfQBEk4JXhr3
	WfwYdhdYQSFoYbPLCSKIEGH+t9n2azLv2ckjiJgzqdSHDtCwBUWNYo+lHQZRsthhf8FBqVRGVbp
	rvYdwYh4NqzLki9IjmBzN3/h926F2pDdu/5VPKJDjwIQGWMu7wG8yCdR0Zo79NNN/nux
X-Received: by 2002:a05:6000:310d:b0:4ef:9836:2795 with SMTP id ffacd0b85a97d-4f008068964mr199398f8f.14.1797893465021;
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] ARM: dts: aspeed: jncrp: Add front panel LEDs
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.6516785981573255544.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=305;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=CcgQ198ITU1FIduUMVREt0VEQATyfuXOa9T+HCJxtH0=;
 b=oPY5pr0LYXo/sf6HYmmkgl+uJzonOId4ePDNw8dysxAzmDIYYA8Yt+rsEHAi4UfwRUmBdQ6pR
 z4k5aWqB0DmAfpDe2iCvvipddb7WTplAm3S5nby1iXFOGQFgspqtGaM
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_145108_287829_1AA1FA85 
X-CRM114-Status: UNSURE (   6.33  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 23:09:26 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Describe the identify and the green and amber status LEDs on the front
> panel, driven by active-low BMC GPIOs.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>

