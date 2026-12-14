Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63B2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ma5MMUl4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gadT1K8a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=; b=ma5MMUl4owf+RW
	rKvzvMHn+AyR1FKr0oJVcuTaCB3I7rhCTm9066hBmDAAS9zbUQ3HFc1vqw9h/DvLuTFNZhUw2Z2Nj
	PJyHXxCvuIw7OhVtoWQFzICFQH5GJ/o2rvKXffCjK17KgOiEkV3RMTaHHk/5TMiVvP6mtVRyQlv1K
	27PnlhUQhyVyFrmGQVSuwDI2Sue2mUTnQdY21LbamEi1Q08wGdyC4LG/AOaqgpubJypfjx5+yjOIN
	ev2NRdtJaAsVnm8iyR5FxcyJZjQHzI2ZHUI7MInJKsjxKmRMVJ8mScM0N4s5duCjjzWYzK5m9Rq7Z
	JYPkDfNSWqlLCdD+k+zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWd-00000005zUQ-21DN;
	Mon, 14 Dec 2026 02:10:51 +0000
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvWL-00000005zLo-1V0X
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:10:34 +0000
Received: by mail-oi1-x230.google.com with SMTP id 5614622812f47-57e468d51b1so917727b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214232; x=1797819032; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=gadT1K8akNYEEPN9f/1nFg3kLU2BjDNgg1evRbXZIDgJerkJfnl/CaIzToZ5GCICcQ
         L8B3ncXIQJJ7U+fYegNYf/R4u7tfY/2eV5Tz+2dFvfJyRyLa2rs32/uqbGkm02pzFc8H
         6dQhW9h0videUJNM/9ADHxsPvABtnKeSaPM8GSlzaPv+JA57luOVgYCydbOppdwBiH7g
         hqL6dvk3bUBafscNRnqUWvvyskDfQfiWeX7U+J1dHhVc/b7kjy+vX6KHt1DLACcC8NoX
         4p4WqmxZd4acJ4lYMw00i0Hv9XKnxMsuIIyA1wHFxGQ1ol244hS2ndMhKI9SEf0OZVvM
         rGtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214232; x=1797819032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=tFmQ/bNa6K3FlIIQ5YyKdkBfS/SvaD0f6PvTkPLCNUf4mCyDTIvdLThhHnieYVCNAd
         hloaSxUe5r+azM2jxojZxc/+Ga7Gv4sW7DYtqDv8HbfnPpufE+RbxneTR+uKJBZa7a0w
         05JjGJiRUc0NlLFmNt3LzB3T2ftI5K7y0jIQoCXAvtWq0mRTdz+7Wztvg/483eOkoUaP
         8OnoakXOAtkakOvv73xJYjHL/GB0GLpYfHwNzQPQMJUEMGtUwf/7pgB/dR2QbBargpL+
         xumVW7OQjUIFes1ZCff8hVqH9bJvrD/sK3zQdG77wYTo9ReRHuBAF6t7RMYtmCtlHx2O
         X9FQ==
X-Forwarded-Encrypted: i=1; AL+hErHo2DErZ80XhDskio8aV3SpBA31Mj5JKqS1Oh3jKywqULE5SkldFjbbuQC4Rjl7MvQwf74SfMr7sc8jWXeSh0ys@lists.infradead.org
X-Gm-Message-State: APuU4Z/sJnkFa7Lsny8ClsXaQP1RKzAjzuC0NdwYqHS7PsBg3ZjKMsNm
	+bUyC6FK52bC9sZBVSfOyYVsTFpF2Ga4BwZCOZNtkx4PvnNAorKhLlSt
X-Gm-Gg: AZFdTZf02itJmQd5ijO+kFgOEbXQJOhbKNI6RS6FmB+hGIslagDP6chO170plFSfYUL
	yElu8pd/WhdgyydhqMiSxS5H9mrAOuuJ7Ab+Kxl9ChkVlYDqn6YcBOt4G1nmInCplvjWvSyMZwP
	k6j7JOFJIOpGl0MWHuQArJ35q7feOffVP2nY8iud46a/qbDzUmluU+YgWNYtj3ReV8fpHZ0M5ir
	2ke8+OE3CAPzSJo+XXqlNgAyfY0afyvkkK/EegIE2/ECTVkVxdij4mDfkdrgKXwWEhh9pfK9pHD
	U9CSlawqF6TdXdHqdSrjwKue2v0MuzdFHpfKpgPvhVXpR9WrjUjm5N030QeZ4TPoxfBtANPg8OP
	TVeh4ov7AqhpCIpSQAEXDPbsJWyb+Pp+vss6fBK5lj7zNS1OjCG7wzFQdL9dI0upDcCEqjLI9Xq
	JU3aT4wtCMlZq/M9VdO2+XCa5l4ChOkfZ86CIE5n5yrWMshOlx4mtxIb1FNfazuwo4ouWWjb0bR
	fexqhrWNPMhoukv7t4KEy8uS97mHimHIJMeEQwIsln8TCduwV8UzyINaFY7kx8a/+/KSphFGh4M
	mp/LCkNOMHN07VLcNRPsq/U8383jPKj/j6zSQG5bU3tQFlIE2j0r+oQHoE47sXlbQckaz6EI53y
	AzNvYfWqnaGUuhrH5PMYMXAhsb2sPfQ==
X-Received: by 2002:a05:6808:221b:b0:4b3:98f4:f057 with SMTP id 5614622812f47-57fed868a5amr7942033b6e.3.1797214232571;
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71bf3dfsm4655550b6e.14.2026.12.13.18.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Sun, 13 Dec 2026 21:10:29 -0500
Message-ID: <20261214021029.2367657-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025619.3129204-1-dianders@chromium.org>
References: <20261211025619.3129204-1-dianders@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181033_405092_12E09649 
X-CRM114-Status: UNSURE (   6.66  )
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

[1/4] mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
      commit: 4dd747770720
[2/4] mailbox: Find a matching mailbox by fwnode rather than device
      commit: 7ba22da0ac38

Best regards,
Jassi

