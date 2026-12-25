Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F89606A321
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 12:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PR4IWPDP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tuABxyw8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=; b=PR4IWPDPqqh7QX
	ayA/SHM2hECkM0vWDWoYn/X/EiOaCJ7OwR04R3JJwIsfJf+upBR21IHdtAlRxRywLEKrjSIRf4+rp
	H00RFEghBDhPjZni4sjpUtAGjNxQtY15dx+gPEUrfvMBgBwsZ445ZzJQUGwvXJGEM2yHyPq+v8Ce2
	WtoWrmjbTBUnKdHqlah/8csZ1/GE0LmnXSmPpK7MaveuRT83q2eaIcOfOZoINorKMyUIGTzjI1SeF
	wSrRT5H/1xmVQPowt2nkeIa0eULWMo5EtcT73mvHioyMZgXrLcP/GGLlzi2HgWKQMd6mf67ouwUT2
	5UeWoUlEH3f3AtDHc1Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4mH-0000000GNzS-40Lx;
	Fri, 25 Dec 2026 12:52:09 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh4mD-0000000GNy4-1Ogq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 12:52:06 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1d46385cc95so158902c88.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 04:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203124; x=1798807924; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
        b=tuABxyw8vDgY+xAW8JcMJGfVe/eedxNpmIFF1i25NuzRRDRHyf9xsD2KuPHnmXq8+p
         /vnmbIdI7dSSw8WIJ93WqkT5zFfCalspwo5mE0btzSCXg+PYEbpTQPqT7oG2MAEZ2JVo
         vIarggF9Vrp6V/R1CxQGYdvt2SIXt5aXzdYi2tG9NC9grL5QzC+jebMOHTWV0Cud3tWv
         gEA+odA43eOg47TziunH7UcJljl/QcMRHfgkWDCuPVQn7dVOLxtNwgB9TZxM/z6c7XzO
         i7TnsaH17gcYWtXEYjdrCR8lIrCB/YxAeQeeUA6T32iW954KmMlwQwVjNlg7L4aaNMMH
         r30w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203124; x=1798807924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
        b=KQjZ0n1c7SQ4GPIl1JeNmvDdd4LxNOxFCKomSGT+/n15ocuQiY0nAhvS0IzdyWLBlT
         kSuBSObmGIxTZywu+bEYwajLuQ99La1bLuPHGE371QPPqZ6XhV1HFtixvGzW+K6AoxQA
         FThXxlpa9s7OIkUjRRPHi5dJnci4oMw2VfDmexF++T4dI1lR1HtSlVISv/ece6JUxP3f
         9mdv8Y6uidlqwKGlpTq731879wyWamNhnNMgpVw09p9z3aysmiWHVezJIeQZ62Rxsohj
         8KI67YWKcw9X18qZCyG+d7exKXDC0ErGNSEgQf830kCC2Z6AntklIuXv58Wmsc8+uJND
         kW1g==
X-Forwarded-Encrypted: i=1; AL+hErFLbM4K0YgW8VKiVNHBGO50dpADgpB84mvIjZAx2Bm00yTXRnBzOcdUsXbGHb0/fnO3s/iFWLhOom6pFo9X+AsK@lists.infradead.org
X-Gm-Message-State: AB4q+uH7/yOYuE+AaNtDDThue1Uhi+QsSZ7xGf6YHmgOb71ubqcnvd1w
	/faZLORFAX1thfj9bUQtwvSrwOGVEJxCpqQx1HsLnJWhzUxUB3i0ONvY
X-Gm-Gg: AZFdTZcfDj0DEgpr4l8w/8E1ZZ7CkePu1G9Tbfu9VA4ozUPQbmCL3o1jeS/NWXA1Gga
	iwMXHq/X55GNH8rCqKDwdr4XuXVWGyp9MKUEhaNQOWJimPXyogrd68Q1SjQX6V7CC8fRLSFDaQG
	H7BonMzB6TyXFMuyyZU6V/dZ1P/D1tmd+oi5mK6kCyXCie+EkvXVXFRe2Jej4rG0rmKN2OSR94L
	eK3Sb51Lcl9n2Rkly6C+qLNi0ZfUkiECRrLI5DGuq1BNeZhrFYG6N9llSePrbGBOYg4N44GJXuT
	4XapQ70RQSlFfJQ2Nu/mwiD9ZoWoU/SvYed/xLrtewuu4Dn4CeZxYRolw+HgYi/Nlw1yvTcQ6N7
	1RZAGNnraJIbK7+PVKZErA0mOf3WtOtxbItSxEd0h1Y7nMf55JrQ57a8wU6yh5EcB28kR/ksNts
	tNUYYmZIuXdBNvk09e36ASOLck/NAVrrTswCLUj7a0/dNI6w7178/8WeRHbNyheaKBmbDP176Yl
	e8tigLDrVkFqORPFEp2JN98rcJYQKi0g+lhR/3swsvhI3YfumgtaNyDxMGeiUVovDXAjP0yzdDG
	1F1wUo+cpkHKO1JEw1M6kXjs7F2vcG2RCGKJcHHkdYijbfOXkgpIMDfeLI+LreRPaU7hxalcCLl
	9nNxd59tIYJhmT97q5gt8XRcR+YAIhmb1dYBOMtZmQpHyjS/BwEwKd+qiCNBlU+Zw8joCPavc7M
	g=
X-Received: by 2002:a05:701b:451a:20b0:1bb:163b:d71a with SMTP id a92af1059eb24-1c9b76f9574mr9632114c88.6.1798203124293;
        Fri, 25 Dec 2026 04:52:04 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm56683185c88.12.2026.12.25.04.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:52:02 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Fri, 25 Dec 2026 09:51:56 -0300
Message-ID: <20261225125156.9655-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_045205_377875_44E7E55C 
X-CRM114-Status: UNSURE (   7.17  )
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

Hi Chen-Yu,

On Fri, 25 Dec 2026 01:29:57 +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards?

My Cubie A7A (V1.10) is Rev A as well, and matches yours:

  VER_REG           0x03000024  0x19038100
  GPIO_POW_MOD_SEL  0x02000040  0x05555555
  GPIO_POW_VAL      0x02000048  0x01045440
  SGPIO_POW_MOD_SEL 0x07025340  0x00055555
  SGPIO_POW_VAL     0x07025348  0x00000005

This was read on v7.4 without your patch, hence the 0b01 fields.

My SPI-NOR results agree with your Rev A table for PC: failures at 0b01,
no failures at 0b10. So please take my Tested-by as covering Rev A only.

I am happy to test a revision-aware version on this board.

Thanks,
Paulo

