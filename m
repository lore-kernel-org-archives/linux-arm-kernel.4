Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DFB606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 02:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZMivuo9R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CWyuM+rB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=; b=ZMivuo9Rdhtao4
	+g/USVo96rvjPcYjEPkN7ldj26UsEG19BsbnODKPjVPZjPN74dy5XTBVhQjrIkm0KYJYGI4YCBVeO
	/79egVSdYiEhz5c8mpKjGQViKs78oKvzF//slSGU5qpBpDHvhos96+tEOZzDCWIxRD62AbMnPoXtj
	zkTbovGCZx7bNpSKlzBj4ZGS71MYvsc/K1Vzain6DHfxdpcdOP8R34DA/v9AmcH/PU/Z5CIYBMw/D
	Jkw4Rs25MgUtrjnSwzQwy78oBAnFUsjvVSj861I+26FjTzoou3Mt2lg3LKSPQHVPdXlgXlRg3fdwz
	Fb/zsmeKcEjGlQOookvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOUq-00000004Q1v-3DiV;
	Mon, 07 Dec 2026 02:30:32 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOUo-00000004Q1O-3MYw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 02:30:32 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cdab938dc83so1024956a12.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 18:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610629; x=1797215429; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=CWyuM+rBRw7j0HmWDNfu1dndOcYt5qaXYitZudrgBEVERPFCzLIU+3GhvxDXBwk9D6
         zGGIpk9cFpVQwQzEjPR8Q5Hy8SLwypL5zSDUeMvjsDHOhdhQOldjhcQpr+I2XTJ9eHP6
         XDt7Qe9UqDeyR0v1fxjlD9bFbLqYZkW6I/UaoNxCIVn7Eqid87pYvf22DUKslrmQgMIn
         5GpuuRc0mHoRshtz1qkR07lAHJWf1pYoEg+h0PkSvPE1ip4slfxo6S7+9RfzbYelPIVE
         eoL55/JvZg6fjcZfRHUNdybQN6SHLSELtTxIPP8E96r+YeP0Xj1B2HuRwniMgKf+g+5A
         tSgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610629; x=1797215429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kDD/eJIBgJNJeZSuuswv98vqISq1XdsvCxiolVexbY=;
        b=ANfOIdM/r8+OZYdW33R8a6P+3AOjCibSpAO8NLgabqKo1RXnKjY+7IMK8kQ21VpOmv
         4abOmpovQjKPeatXtpGYRGJEAPp5ZEZ64qHfJbBd2nbDJcEt/jPglILt2nuJsYE0KqXL
         TO7TPoGITMso8Hmx4BijF9LvnRKfkMQd6G3nQz+y1NKKzfpPoVGOq9MuBQWjZURTC1ww
         57p76vlLjiIX3uq0iIAYrolAr7MVG0yAaUr/crjmqxohOKfnRDAj88zFfq7ZDk9jMjem
         DDYA2bBFivqnX16RGhRaRkPJgH3PeuKAQEcSxNvGuGzpf1mqMcdvg8sfk6MrmMbk8SM2
         X8xg==
X-Forwarded-Encrypted: i=1; AL+hErF/JXOlCaHnq4hlVYTYqFev3jvnW/8y8cG1eE5TvB7JkuKNicByH1X97NWsOrOyIfMIoPKnEcpdwnSbBi9Lgvme@lists.infradead.org
X-Gm-Message-State: APuU4Z/eF9UhDpJWoy9hNtWR13zPUWArUvvZjNp7kspjqhdXbF1FdwvX
	couZGcQsiuv/vN2RDKFkgYzDYRE8kh/exjLdGxAlSR5tVbwdJarRyXB5
X-Gm-Gg: AZFdTZeVOjMdrMmyxFkTUkG5w3Sy+RFd0WUI61qiXbc08HnZf2YEsAUJI6qQU7YBh90
	h6vF68yHDi6Vv9EcUQf5XlwXYRJX37TB/yh0xPyaptGb/apvr27iJSKFCXkgl3aA7wa1wkIpOp/
	4LfSrQCQg+UpZsgr/51Dg3m+1dpiHqRSYlzLN6QxqmWxV22L6XsVrIQDugvhTbHbeGnQHrbgA2U
	LPJwCspHRzynd4zxBj7dgAdPe94Cmd31uOUOmKnv2CwKzQe9Lt8qa33mP37fR4bXngcoYBI6fJ/
	KOUYIjY1ObJ82PunMosBTSMeZShMWIKPWbpzcpppOZ0ClvT5sUJ/PNQMUKeeFLTvYyqos3Ux9o6
	7yxA5KBf1/TIu6xlJzL9Plz95pQXUDEhwYOimdbW0wFOiNzsrHK4jYXOIy47GPTSByohKxqHdQ4
	iYEdsHopvgtEm+fGEXn1fv+88aF1vMRq0OCoUqbcF20Hnw/7ksROJlXiD+sf+atbCcWX78b8dK0
	xyd8oqx8hbbjkXj0OYYxP5SFymhqr3o6v/2q+q2ED9RNZlL7SabTCZR+o+ed3b5wpwauuyqDQUR
	FyolSrCUe01RHGpvAbYezws=
X-Received: by 2002:a05:6a20:e607:b0:3f8:f792:2373 with SMTP id adf61e73a8af0-41561e2efa0mr9195876637.48.1796610628675;
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce156d381basm180279a12.11.2026.12.06.18.30.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:30:28 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: soc@kernel.org,
	Olof Johansson <olof@lixom.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Mon,  7 Dec 2026 10:30:19 +0800
Message-ID: <20261207023019.29732-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_183030_840630_9CE558CA 
X-CRM114-Status: GOOD (  13.31  )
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

Hi Arnd,

On Fri, Dec 4, 2026, at 11:46, Arnd Bergmann wrote:
> Yes, that is probably a good idea. I see that they have been contributing
> to the kernel in various places, but those patches seem to be mainly
> for the server chips and I don't know what their plans are for embedded.

Just a quick update on coordinating with Phytium: over the weekend I met
a low-level CPU engineer from Phytium (Ms. Zhang) who came to give a
technical talk at the embedded development competition.

She confirmed that Phytium's embedded kernel tree is currently still on
Linux 6.6, and welcomed the effort to upstream PE2204 support to mainline.
She also mentioned that she plans to speak with her manager on Monday
about coordinating and bringing this work to Phytium's open-source
platform as well.

If I get in touch with the relevant Phytium kernel maintainers, I will CC
them on future series.

Best regards,
Harry Bit

