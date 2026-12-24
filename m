Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000BC606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CeWQxP51;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC6aZI4A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=; b=CeWQxP516b1px5
	h6S/VnNrfSrVmaUkHIhSPYzS8fcF74201N7r/RPc6J2sSS1waUpAe6mZRoaDqCMdJ+Rxa1NfILkMf
	Sym+F6bPs7kZZGItesUYAXj7vHTJ/jf02YIKFpseL0T5g5S2JjEdM4h1MOENyS80b2s96XvzUrGjU
	gMTq2Zg9w+1Eyo9zpauEqDxf4E/+BcFv6rlfj5pkKtebr/Bd5MiNMh41CBv+1kJOC5LIJuEjq2qfw
	Q2MnVGu5XZXvnnCAHUjZZZCs+3RDmgQ9YY8fsg/UJ1+xuzxCsEz6WntIhJR6vWe6jilem/TCrhWg4
	rbItbc99x2LjMK40jCCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmLX-0000000FXA6-2flc;
	Thu, 24 Dec 2026 17:11:19 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmLV-0000000FX9W-0HkP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:11:18 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso18797395e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132275; x=1798737075; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=LC6aZI4AavQGYoj9qJtKcBSngmkUpeDm4+mn4l0zbs/eqG+h/fjdKeUOqCKqq4twEf
         8Djh6e1/xmEHgYk/9FmplOIfT7ciemqIGhPZ9fQs0u3NLvJQ6jkgCA1bJxCBB+A0PQjv
         wfvhaDeSoW/i7jngdN4sueTltmhV+gFGvb82LYmrVlBkPKFr75gq7Qe46eKA/OfHhNdZ
         dBTuXdT+wW61dYpymrT/cemJr5tOQgN3plPH8yy5EIMlckYPcT5RW86IVI7srC1RCqR4
         LcyfKZdLII25ik0VhSt0LHEJm+4IVWzU9DEt4K7yOJaDy04Xu4Ai4Ubf0IxxPdTH7eeq
         YEZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132275; x=1798737075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=JE+J9jVgRxBffyeXRkGNnUZqDF2UuV1XwccPeyaY3pmCYrvOlcHxUwwIbLkTgValPi
         IrK4iY4QlbjSf0skwHNpFuGtNuKqShRyU49TKDm/DGa4IlTHOlnabBlDVxrU+7NZX65G
         l6QO8hOfw9OmCsId5Xb48jfSA9RWvMdxH4RsrbTenFe7Zl9erw3XLoVE1qPQtkWlP9wG
         TKr4QVZPz9IWmk5TTBqQt3J7+c3ukwHASATpJv7/Pysmqfa3IO9cgh5edN64tES75frG
         QiL9Z7/aWmdapeQBZPRIOw+b1kYJSCq7AHO39ekcews29JiA39lvOMFeIxHo/ounC5bh
         gQkg==
X-Forwarded-Encrypted: i=1; AL+hErH3ySWrP/gvvJyox28bSKApsqha1BjEVy3L7vjbjwfAGIp3qFNaxhbODWC2004OyjLxhO9lXgbc8TJGJoxFWcY3@lists.infradead.org
X-Gm-Message-State: AB4q+uFQnX0LG0Nwl1r85wRk2ESAy5OpyveYJVGsw6Hi1jiYO86A1fYz
	fWDFMn8mWGoLLRhHs5RkTp+xxEoY7kQ0cbxhhcIT00+GEbiUDyY+RnNt
X-Gm-Gg: AZFdTZfOCXreD5BqpWNI8ln3nDsUpnvhbUv5RogFmd5XC8/p5xb4obfvJzh4eZpEogE
	87D4UCQ23f/giM/zoe5zCzPWlA28Rso2EK9P0oEixcJalgEBDztVnZ2FOPxnkfv029ElZIdqiB7
	qTd5zJQIVzbfwAqzljrL878HIouQ6rWoexG7OrB9LH48Vx8dQ3ANquEkGF0JZ2srSD9/fowt/E8
	KbNQu4jvCvS87nfYcxJuPyZbZ0+GgxwhAL50SF8RlVL+alpttBAhgvRnuc0cKXVK7D0OZo35v+O
	GHUpQUBOeWSucz1rTBoVX2GyayHP7JYKJhm5Xt/TBlYTmMolf6LtJqzche5g4B6lBqJPn9+Vax4
	8wpKGUEmHDGRV90O7OtQEwMW9uCAtmHk9Otl71Y9jiMlwqk6Cay6g+g7Iw+DJBA4MeCszpC3Kz7
	SZZw51Q7Q/LHlecnlomFELohmonR+D0lPeiHEjfloRMUj5iS/5PDbS3Z0qFZxuLIDiR8DXgxlNN
	I6XvhEH/2yJKM4YazQQEqpJB54N0CF/t2XijTKcJHZC36EOEeHiEEdAaJnIROzjOj5NbTt01VWE
	G5gVFF3/DCRUgTa095C4mlDPtcuJP392zbTyzcikRpJY8fIQe84h90jo
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr132480835e9.9.1798132274832;
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 18:11:12 +0100
Message-ID: <20261224171113.426680-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287491@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-2-mehmet.fide@gmail.com> <sashiko-outbox-287491@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_091117_125776_D1F8C56D 
X-CRM114-Status: UNSURE (   8.06  )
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

> Can setting i2c_imx->state to IMX_I2C_STATE_DONE here poison i2c_imx->i2csr
> before the first message starts?

Yes. v7 leaves the state idle in i2c_imx_start() and clears I2SR_IIF
before it enables the interrupt.

> Does i2c_imx_end_xfer() actually prevent further interrupts from this
> transfer while I2CR_IIEN remains set?

Only the pending one. I2CR_IIEN has to stay set there: a registered slave
can be addressed as soon as the bus is free. v7 corrects the comment.

Mehmet

