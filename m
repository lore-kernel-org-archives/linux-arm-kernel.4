Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4AC606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QrgkR9AE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5XUeWP6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=; b=QrgkR9AEOhmedh3GiDHZlPjmhh
	chLxUVZ9VK1/0UNlb1Admj92U8ljD3QkjsGovVabPUUL+RbuO1F3MVK9mbQJvZFYp9VjjE/WiQijP
	9awtsZCSIz672I6xhF01/yYBjAWvDA06wz1mBaWbql0SGoLDj8RlM5J1yU3mwjYm9Mt+cvIdwkGRa
	h4UwDMI6nMVpPafps4o6AJgrpe2gqFsFAdaX6WToO+OCLMkp3m+IkTEIwXeRaHw36dlLZ34AZgpf0
	Z2X79rpbDfja35h8So+UEoG52L0Tgzi/OXXlHHpwg3LTTHbpp4y2NYD4hgnMJNHwPgBlrxFwLjSOg
	+8VyGWPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJKl-000000072ZM-2SK6;
	Tue, 01 Dec 2026 08:35:31 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJKa-000000072Ly-2JDn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:35:28 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso6863567a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 00:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114117; cv=none;
        d=google.com; s=arc-20260327;
        b=YcK+DAXAn58bQGXdE1CY1IIjONfbHnZipqMNgmlRfIjw6KKSUy7TAi7AndS6YFUKtZ
         Q12epUlRGlaBaE+4dyVqmNOjSjoGvngoOI3lyBm4Q9k9WFfJ867KwlVkoGSsNZ5KUjzM
         Dsez2V4zyW70nxXCywD0uejl+Eb4+vHnq3yX2F9WxFjzEzQYE8VW9SQV7LQuXmv2drNe
         vzOrb+a6zAqYRat/0LhDy6NDEiD+j9695cBqJ9mfbid+jPGtzjxD5B3ps9RY1juKm/kl
         elEllm6N2uwowcSERTNfI7VY5lx7jmlqpKnRihDXUMATb8+M/gzRtWCEpg6aTFjeFPL8
         w6MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        fh=QyQtB5l1ptqRN87EMcYDsjr9y1W8Fq+Vk/KJ1iobHoc=;
        b=M4FVD11iBJX14FGylM3wjKvj5iFSoXP7uZzl+WWpo1jEGxleJ072D4o0R8NIqEzr2N
         cwwJ9hemIpUNb6IZQx6pk3FtC6LBmmSibKQyiRY8W+GecTtjpo5bSYa5sHwNGerdykVv
         +rD8mkP0g6E5MdQJERhDM2QQCqA6FYImK3mcoWiIuNXaWUWTZlHWIwJGgI342qrssNVC
         TQjJvOS+6TD3iXhF8E7sU2XkG1tUfstKCcWg5Ttrh8Ki3YDOxzw0xETAH3cmJN2MgICB
         w0EFbrMPDwjU+cKD8G69IGOviR7p+yDI2otawBk8DZdiLNDcmRizv/pwmqgeT3uA8j1/
         fYBQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114117; x=1796718917; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        b=t5XUeWP6Zx+WfDSuljubPI53QWemw3fg1BGZNOw/6r8CnGT/dvjasfgnCLCOd9duV1
         M970ZicOHVhTYS5A/lVZ3CQnPUPyhEhUEf5atkuSQg8p/O7YUeCp4QFkW0BfL9efbAxA
         Y9Vx0rMcYSs7oYmu1k0ZknIM/Zk9LUk9QJ9Qi+3rCv6HMcT2E4tpOydsKxOPYW/4F3hP
         UbH++YSysjlbg/t6Fd77mCb5xSzGDKxZcgAr2zwi36OvTjJeUJRwUdp+sBCwuGNS7KDi
         O6UkbywRLNglRsCBx5HK4HgrF16ok7jBwaKnJHTelJyCyuGxhPd6fvKfoHruqx/r4Ltg
         2yvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114117; x=1796718917;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sKnKClluxdPViez+D9Y4F2f/FhNCTDXvx1DRxacTZS8=;
        b=wf1DNNTrY1gdJMkBTCdqTm5xxM4kcKQLlXforQQJ0TwzAsZSnr72/gjNEPbeI9XUY7
         06XB6ktt+7zcMr10JFWE8E63ahpsD+wOKnLuC8i3FndoTl567J6grnOcZGHH4OIp+JKO
         4VY3wUboCjeEvm+HGzeAw4mPeFCaBAmPNC92CnAWhxqdjgStmK40qnNXALIildRbH0Q4
         PwxYJZtDS6JZ8lMkYiuiHPJbgEtkbZTtXqKfW2tFrLZFuza2VDFwf0r77MMk4HHEGrAE
         aSNAOr+ufMu+RnIFuYfam3AKJfhDGcKrC3/0tXSyOT/pVoYR9GW0IHedIg/ZGxgWVRHg
         qJ5Q==
X-Forwarded-Encrypted: i=1; AL+hErFFUjmFVsx98x58iVzORg6OFReWahh+a02eK3oWuMC9fJ7dUc3wHj1My803SgNqbHaC2qwmD4kVlpxKm7WO1xdk@lists.infradead.org
X-Gm-Message-State: APuU4Z90XtXljueg/EMV1L2Vdxbsr0blTQIxQrV/nAyTeqqTw2zScK/O
	aChZFOlAOAvbl0afhJEo6xyDYmjtMN3hxCh/SNAuHv6u6QdOuD0QUl8fujOfTjJAUcvMVJT6+6L
	lFMsCeyRYE82FQPyQTAnGhvFAm1TozDE=
X-Gm-Gg: AZFdTZfT7mncD6Ik4z9bjKMkLPu/QbXIoVoz7w6Crz2kVnF9Kr3d8445hkQ1oi2hNIP
	0dFXdsl2SoFZZ4E5CABNoTHzMZIgE33q/MP7bKULpl8sLn0yLxfD5cpA8Lagc33rBOImgit/5Og
	oD+APlEqehjMbd2C/qV78/TVUag+Kku9RcSmXdCpI+tn5iJwqvrT+Q3WO5ttimlPdKzOyBokbRZ
	o3YAqi124+CvpJhs7fRuQl3GAGFYcRTvJqtpGDzldw0seCsO0QGQd7OgUGntYkU8wu4jDf+Rxb5
	0g+wvHVFkbBq4gFfSOMcPAEhcCYUCTFZ8ZmIl+++o16aiKll5NV5yfMhtR/rVYImYYmtNLTffdT
	/SIEOQ80Kq0INQRdc0DJ78Ud81sPo78TBsW7Un8apwt89gXQ/E/YJd+wNbENKK5aPLLHVj3OO4q
	hx9g+BsXAoSN8CQYg7u2V1tUjnZraxXVp4lT7c1VZYidNuSgWB
X-Received: by 2002:a17:90b:3d4d:b0:3b1:6689:a016 with SMTP id
 98e67ed59e1d1-3b41c9082famr24755405a91.16.1796114117292; Tue, 01 Dec 2026
 00:35:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127092345.12383-1-phucduc.bui@gmail.com> <20261127092345.12383-3-phucduc.bui@gmail.com>
 <e8344834-5cfd-453e-af28-5a2bc385e582@foss.st.com>
In-Reply-To: <e8344834-5cfd-453e-af28-5a2bc385e582@foss.st.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 15:35:06 +0700
X-Gm-Features: Aa3M54rRw3lefNKK2qVqy3uyEWU0svllYQ1VLEPHM5F8UYLmckO3QDcfH0a1T9Q
Message-ID: <CAABR9nH+LrxbRPCRoj5J47-g8maJUKHMiUueEJszjwbdyccfMg@mail.gmail.com>
Subject: Re: [PATCH 2/3] ASoC: stm32: spdifrx: Fix refcount on sync failure
To: Olivier MOYSAN <olivier.moysan@foss.st.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	linux-sound@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_003521_629124_D353E383 
X-CRM114-Status: GOOD (  10.40  )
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

Hi Olivier,

Thanks for the review, you're right about the trigger path.

>
> I realize that cleanup path needs to be at least re-ordered.
> I will think about another patch to fix this.
>

I'll drop this patch and leave the refcount/cleanup rework to you.
The other two patches will be resent as v2.

Best regards,
Phuc

