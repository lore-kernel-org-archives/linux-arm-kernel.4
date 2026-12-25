Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECE7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 18:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s0ZdFx7J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UnwU4TO1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=; b=s0ZdFx7Jteapbe
	C5HlBCxa4fJn9rdpCno2SCtPC/Bw8VGQmT0Jw5ysqb2qKaeUCaqSAUc+XbtOfh7KCGSrewlVfvIAZ
	seuMGwhk16OXM0TFFmLpUDOYxWzivjR37bJz7QVM6aZiCr3N4RLp9rct/c+xOcnZx52ubs6Su4QNF
	/BZ2bQFhAA/9lvoziqb4TnsEIPdCxxbB6liWLzo0MoNCkt2dhPCIy6s+9COQZOgkMfeafjWDa2oI3
	xwDhCZhSRDW0EbKvJP/kHz23s9QBEJPd+M0g5QxFnQ71v1ZlawfqTz8Giotzyu0kdjM14y5/c4tKn
	f9ay8eHrUxiMdjV63bnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9oK-0000000GeFA-0e5a;
	Fri, 25 Dec 2026 18:14:36 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9oH-0000000GeEk-3Xk2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 25 Dec 2026 18:14:35 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38af265f23cso7635478eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 10:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798222473; x=1798827273; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
        b=UnwU4TO1pBisfwliperbZX7v99y71653I4jS15QWbRrBMpVy5RcYXfuqcnKBfL5A28
         AmwWCOl/3P0clehYUB2MhQQ+YX+jsCw9yIwNoClw+epv45DbrZ514AzfMaLpPvGtW3oV
         0r2SFuU8DABoOFzm3/Fud8gzijQUeOE9tzOyg0pSltJ36QX06TwMD711HdAeul+307v7
         Swa4nG8nbY1x1FXwHcrVf1nLMVt9hPDTx3gndQly+weQ8uoLHLclmj8s/yZDgmiX+tDe
         yZPbQ/Zu6a+j9eyKAIJI6iEFtYT3QGgJa6qfhGeEcwlSSZy9XkfSwoQMUOpj30fDkRY2
         JTLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222473; x=1798827273;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agSCBtkkv6bmRQI1/jwKXPV6pOAiI0toMDDddJ5mny8=;
        b=iNcthzIL5MJ3xEEGU1OIT4mW8blLgLeXYqgmHSHLiofFoeqSmZBQFaxIpePDHQtgax
         uO/v2msdQNiiRPKNYOqgYDYabtz0WUSwSLDKCYOvqRQrhB9fCB1bhq+AFnO6BTE3HFKc
         Y6GUITEh63bpOs2qB9rvuWLjWqDLH+Wou/KHZzcZxvkgDv3eGqmOt1s0HaKM9rk2OYhy
         PGYbiwRT3OcgmDsB6b3mYOJ/tkTJ8vAC8aQALrqFbPb+aVnoOy+f5uBFyB+gQqi5rv9y
         5JDvSqzLn7eNoVQKLKWTU3VOj79L6+Ppiykez2+iHzllumAdlq7LC7vjEQKV4v7a53kc
         RYmA==
X-Forwarded-Encrypted: i=1; AL+hErG4wyLFwsLwjI+y+xN4lFmn2LWQj0fXR/XXxsrGxaqTAl+7S4JYo5c5949R73hb7Wy9tmcSEmffVP6cm4MrJSR3@lists.infradead.org
X-Gm-Message-State: AB4q+uF+Cqp5/2vzO7kx2BPuOz01kA/qaBwmJuAI5bpb50G92m/IH1oE
	nAItR5pzarcO68IAcgo3IBZeHr8BAEq1zoyq57CC3HUHQ08buRlSbcDHv5h2+Bz6Nkk=
X-Gm-Gg: AZFdTZfsahFch8DomjdUfFgr2N4dWu5Ooqkd2z8BkjYgn9Y66uB5UhPbnywxhrvBZiR
	uvqOg5qo3wTFLhCuQYb/xCnNoIsOAyMOcH6JC4POzXOBCrv5e1NIPxHjE8BpEDEL+s4Y+b0HOk4
	FGUkogHd2D+BdtdauMUBtqytwiDlb6XwhYctzPys5T1yk5/VmiDD+MqMU4XGqVqQ9wbqAzGLomh
	4bEdwPgvjvg/JaL2Ug1o8pMipVgCQ3RbNLZSQe9d1ei2F1HKVroqztmfAgFtUoa0iYg7XsUj34z
	vbVlgsAk2flxvxBKseOGgkApP28Qo3R9Q5oJCV3teULE+eJoR6G9HO31fLaHg9enSTF/7gS5Q4h
	2RDX6uGugW9mXw2uL094u7yIZygeXEPcPcWZNIPB7mGuqUxQ0BGLS5bX0Xl04lycFVJNJiM5hKp
	Bw3O5X4e88llkTqnObZIJ92vFb13Qkbm3ETC+yz2b+a4gVPv/8K72F/UGWG/R8BzHIWI4VPPkyE
	kbLmLrSNVYxr9upYrIJh86pahIU71fIslEOhBs2YQkcqoL2iZXThIyuw/9SDn8UwgeBllcgF9fK
	zxYQl10p3SdZoLoXOwi6G4neI0IYwtqDLN4tavRz4rYtw/TguU8TdtkDfSG4rjDVQYyjWkKpeS3
	OD+M+KiExt2bP/2U8uUTNmesMW93XnmBXHKQ6JO/AxHTAEStfICVjjEcCmsKC/ky7a957E7paQ5
	c=
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr16798651eec.6.1798222472490;
        Fri, 25 Dec 2026 10:14:32 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm60484758c88.6.2026.12.25.10.14.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:14:32 -0800 (PST)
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
	Daniel Golle <daniel@makrotopia.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Fri, 25 Dec 2026 15:14:26 -0300
Message-ID: <20261225181426.16662-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_101433_888336_ECE85659 
X-CRM114-Status: GOOD (  10.24  )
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

On Sat, 26 Dec 2026 00:34:30 +0900, Chen-Yu Tsai wrote:
> Good news is that my coding agent seems to have figured out a pattern in
> the values of GPIO_POW_VAL and SGPIO_POW_VAL that can be used to determine
> the revision. I'll send a new version next week.

Here is one more data point to check that pattern against. I now have a
Cubie A7Z (V1.10) as well, and unlike Vinicius's it is Rev A:

  VER_REG           0x03000024  0x19038100
  GPIO_POW_MOD_SEL  0x02000040  0x0aaaaaaa
  GPIO_POW_VAL      0x02000048  0x01044440
  SGPIO_POW_MOD_SEL 0x07025340  0x000aaaaa
  SGPIO_POW_VAL     0x07025348  0x00000005

Read once on v7.4 + sunxi/for-next with your patch and other A733 series,
booted with regulator_ignore_unused:

  PD, PF, PH, PJ, VCC-IO  01  3.3 V
  PC, PE, PK              00  1.8 V
  PG                      00  supply (BLDO5, 1.8 V) was off

On another boot, without regulator_ignore_unused, GPIO_POW_VAL was
0x01004400 after the regulator core had disabled the unused supplies: PD
and PJ (SWOUT1, 3.3 V) then read 00. So on this board 00 can also mean
that the bank has no supply.

The board runs from the SD card (PF) with your patch.

I can test the new version on both boards, but both are Rev A.

Thanks,
Paulo

