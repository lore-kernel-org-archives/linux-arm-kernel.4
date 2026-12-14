Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D075606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rf+gXCYc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVZMNf0d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=; b=Rf+gXCYc2Imlmt
	h4EkrNj8kwlBXlx/mpvQBpv3+mIlZZLdzlxK55a6GyJEk6LI0FiWYMUHO1BtCgzf9S0vo9XlRrj3R
	uCgnuimf8WWqeTJG1iw2omcHbt6ppohemvqlxJCSWyCH1rA30ltZaFw3nY5pFsoHdwS8vwNjgOnt0
	t5MB2JcsVRbjcq2hsI8cclDmZitz+DTa4YPRSCiyCwwKUCHqr+vsmspnKx9BsXLoSw3Kf8CD0kNjP
	zNifD8J+3j0HB7R6nGSn/u/dLL37XqRy/fi6lCV7w61a6Qv07IuQJT+BEg2hmEeqQQ5MebwmnVoKV
	YMaOe71nz+/4jS5X7cRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Ei-00000007ULz-08AW;
	Mon, 14 Dec 2026 12:33:00 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EU-00000007UCH-40P5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:48 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-386bd881d39so7095127eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251566; x=1797856366; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=TVZMNf0d99b+v+cDMd1ZGj6LE08Mesu4bG6Q9yU+6b9M/Y6sc5CJGQEmEaVrJuDGoz
         WLb6c2fSatFE+KGbeGhlwx3H+0VJt/JZnsIuJ4jxwPO1p/0M8/W6Y8dawu5oT7kcjb5D
         vroPIjIRvSVzncFtv36bPM43l7YLdsc+4piIwgnirTwfl0Jz1WcOk2HWsq/TFwqXtmX9
         Dfy24FJeKze2SzYN9qhIdie8+YvBUT3pw1Fwdqyvt7aDhtfC1KXaQsUqZHm3y4Bje7Wi
         dud+0goj9ZU6WG+aqM0aEdV9hee3kbTgkf1GN4igvWOuwlZHdQJowQ8NdbLYW5wjVZb0
         rX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251566; x=1797856366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDa8tJnfZQUuGMODaQmYgiH/Uabg2UUy1T3kVtnBBko=;
        b=VuURLhZ0u+iUQhyMYd1oUZi7KeaxmGWC81N1TpWtxs9Ezc7i5NCuZtS+72omlnXwZV
         ZLnojbiaa5AKdoQxbcx6EpTHXscLaDQED40TSrz3VYs+emJtx1dgqf6AwdYmuyJ09kR6
         53ala0czVusf50M7pJYmuMHdBrYkbvS8Qns5hEuynvQvYYEq61fjf7V2NR/lYO5xAWn1
         I4s5C3CeIVhNSfoGDWpeE4m9hALeoZgZLOnD1I5l5oLpqrY8Xlppgt/M9AwMfPsJwEKw
         D07kU63ItwHDljI0gEOr8VmejLMRYIbNj+j8K3rK6RemcyPO3GCcJAKFrEs9WDFxdMtc
         8wyA==
X-Forwarded-Encrypted: i=1; AL+hErEQQlhVdCIm7c9OTfQFarnBpovBOefmF3nav7C4YGl5TjV5LMH90cVftgYjFanh37v9TdS6KQXNbntMdU/kA7GN@lists.infradead.org
X-Gm-Message-State: AB4q+uFl0Hpl1XpDIIz9oyws3VPrPpzcnu23uMzvcZlyJH6nfSREVGfg
	L0cAAT067oizj81BKIOUskHWpHWjTcWyW2119IGNEkvHYMBQdxHiX4gw
X-Gm-Gg: AZFdTZenVPo02U7x98reVAfRfIftiPYQN1XjIZtltqEiGFDJsV939460l97EX/6Lr76
	7W42ybWqX0k9AAa6+0WB0O+NRFXlzrr6nOW8YXE9ew3ufwWKCh1n2mCp1y+bE6+2XgsccOQ8z1Q
	EoIvEQaSfscbGUGwHfKo4I753vsIxa3NQEUI05M6y2l8ta7lJSDYptMxCQ2pDTAhJ0Om3CAfXFz
	vZ8EW/F0vVtlIdUpGsE/pum7pgguo5GzgfTbZ16SSXCX9/GNtYgZt7NCHq63TuatBKGgiKO9BTg
	rDmnu3HlRwhGq1gjyB1TLL+VA+AjEV82jfjQSK6UtHhqrlCpIte3Rwm+3kX1zWIzKEOUwCz5hgr
	D4OdQabKpNV2WSeDNeZGpdBmPN8CXZJ+U9E0kB/H+No1Wi4ZE67ZyjG5PyhMUkYxdZXNfMAWMdp
	3tZfV909B9SReMhkznXRlTnrzusVx0d7fMTyriXjhqD3nFm9P3qxsICg89m7E49bR2U0T0xJxMv
	Hmid6X2vBcRBBsA8GElyrpdgLBeDUE9C4//rfImxmsLhpNq7U36ZL7LJwNVPg3epFoxP6JMl9ip
	EZEoy38XZRnNBMwQOwYaVRNXjXNGEhgOzQivoxM1lKniVHem0j0i7sTy5A3LhFS88VPkaoJuwTw
	=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389fc90905dmr7844822eec.13.1797251566201;
        Mon, 14 Dec 2026 04:32:46 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:45 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/11] accel/rocket: add devfreq support
Date: Mon, 14 Dec 2026 12:32:28 +0000
Message-ID: <20261214123230.1896182-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-10-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-10-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043247_000149_F19683F0 
X-CRM114-Status: UNSURE (   8.58  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0, on v7.4-rc6 with the
series (two hunks of this one moved by hand, see my reply to the
cover): userspace OPPs 200 to 800 MHz, MobileNetV1 13.46 -> 6.79 ms,
the CRU selector on the PVTPLL above 200 MHz, the same output at every
OPP; simple_ondemand up and down with three processes, no reset. With
one process it stayed at 200 MHz (the default 50/10 thresholds; on
your Q2 in the cover reply). I know v3 will change this patch
(Sidong's point on the init error); your call whether the tag carries.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, up to 800 MHz

Thanks,
Weihong

