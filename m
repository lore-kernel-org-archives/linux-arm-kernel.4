Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E0D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MDhcQn9U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rc9W60rB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=; b=MDhcQn9UUnjOQF
	4KEn0sV7MDpJXjsdY+bMZXPMJyQtqpy5A/1iE+STr0m7t65tCrYL7JJYCQi+QNnl6hUwHEwXmS2qR
	yySgx78w8LZxvvE3XalE26QO9RYLEwZ9hOueZ5tfcuIkS/ci/VU8g8eseu5gBVKKG9PQwYnE2tPLU
	sEzykdDAz8EH7bPRLCUFkiyRTV7E8r1/j5jgPhcgeecaenL080SDxkXireAuGdMg6PW5XnEvtdBsZ
	FVbH+JWRiMlntN5/GbZmLhg6dPFX+J+6QHtW2qHRnBc/PBECREWQDGzG9Er3GRTE5yOv8jZu7JzkR
	x74nqtiF/t3f/nrZq2fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV6G-0000000B8Ku-1sCn;
	Tue, 15 Dec 2026 16:10:00 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV6D-0000000B8Jv-1bMB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:09:58 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a357b1c649so740790f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 08:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350995; x=1797955795; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=rc9W60rBHRVoz275oDNhmX70btr+8ow3tEPPXUP1cV0keUTu8snbENxuOLP2lxF8u1
         ZUB8u2HfREbqxT2EyUiSivJkOz7aHFu4AWM/9yy6jYUXRVso9nDhHb+cTIY5jmiDdMvZ
         5MRiFN14gT6k5bSYI3kTBowHSO9yz3NC1uhfAsn6XX2P/ruwN6wbKctBVVJQRTzxI2ic
         iABVEdp7hGLuN0eEs772VJ7Kz/ySh2tyBI7xAn7GegKd7Uy3MDgJpv7u/uwq5kg8bGFU
         w+BdA0jagA+jAUXSP6UFUtwCVRKyB9LFA71syfCfqN6+XqhmHgPl5lHo8D12BelNlCvB
         PyMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350995; x=1797955795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=sc2BDJ7lstaqq+PCsVprvzu7YWqAJXn9jW5TjHXtn1iWLqSBtqxfjRCCWImbVxGqit
         JfFsN3AkvnIhw7BeR1/vKLc6ljQhkBuxbP6bnNUF/A0jStiAP6u+LRX/Iep8uWGi3vd+
         8i/gxyh5hQY72bvEy5CHggPrL6jrqNgtrh4SckmxI8xEix5g5Fu1v6Eom4T4BRfJiCPR
         IcedJmz0XPeqoLh/jRGl+jfCbjxKx+eE7ElNjXTfvpDRAl6FA7SHOvh9i5gAw+U1x02Y
         7aJ07aub5PO+FUJX39r4LjxUlvrfi9D7m2S5sXBv4vjm4TVc99FqhvwaRqHcW4pq+9Br
         g4FA==
X-Gm-Message-State: AB4q+uEpG3AvpV+lTqqxwACMGYySv1JJV/5PTxNyX4lDiZsNrN6G8sJK
	NJUjXf+cCqApjwYm/1I3cVNY9CyBeCXKyOFjgDJwDxs7HxKpNaqP6wEI
X-Gm-Gg: AZFdTZe/Q4WPK5aCIIK7clLIH5S9QocbQ8kfqyybwugnzfGKJo3GtHNkk03HugEuXVH
	CrqiS/EJwslNAJ2EBKgIZ0ghyOBLgTvT/usnH6hQjw4+bXeNLbwxcGrJWehuLWital4T7xn0DGD
	3Ukay/k7KlFe9QWhpoA5JYdm9GiC6kqlESS/tPtkH+leYNvMoHpo9C72AVYu40YV3IVshMvkgQT
	YfnBVOh/X7/P1rax73SZW+DA/izWBNbFO16xylRFkE9jtU2PGGXIzAM4ajI8d9nGQSYxFBWn+0/
	IyLU5xtrtouJb0T/JvT9MfHe+FosfvK8sp5RNl7EakNqL1j0zyfJuWqGWB1Nwzhox7kLa8vBCR6
	KdO4Ng9nbOARoPTAOcYEGXmVPiZ6PZJnOWhY65qDlXcPfoFQUU03mlsO0v8ybfTPF7PpcPRliXW
	x41CbFNbyo+6FzgP+u8DNytZJIc/f9mRHaPtPmx6/PchQ7RfRVfm7SVoFx0wR21eKo+oO54caRv
	JZbirrPuv1Ct1hi6+FB8yjKL7AgaoiTIOxApAhkKof1O+cJUv92zyhdGmkMSlb/CcBSqVVpPHj6
	nX2oYjkapZjurd9KjxsDDE+bh65PADpNfpXddReubjZAZiRy3kuuQxs8z36EgmQ86+ob4h8EAte
	JVavHnn4i8fzdI+ziMDTLoSvJApaSdGjGJWR7oThzffxaZ6RF4MAKh177c+RXdpJxP9+Trpwcdo
	1FeIG6+3XpNa21Sq8e
X-Received: by 2002:a5d:6f15:0:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4e925da2584mr5216404f8f.50.1797350995186;
        Tue, 15 Dec 2026 08:09:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9e96d4347sm1598211f8f.9.2026.12.15.08.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:09:54 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 16:09:49 +0000
Message-ID: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215081450.828949-1-ghahramani.navid@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com> <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080957_435767_5377177B 
X-CRM114-Status: GOOD (  17.86  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

One correction to my mail from this morning, and a heads-up about v3.

I wrote:
> The boot value of the word is 0x218, so timer2 starts with both clocks
> off.

That was wrong. 0x218 is what is left after Linux has switched off the
unused clocks. I have now read the words in U-Boot, and there timer2 has
0x21b, so it starts with both clocks on. It is the same for all the
other LSP devices that have both clock gates.

So clk_disable_unused() switches these clocks off on every boot, and
nothing guarantees that it does the work clock first. Today it does,
but only because of the order in which the clocks are registered.

For v3 I have a small patch for the shared code in drivers/clk/zte. It
adds a gate type for work clocks that names the register clock gate of
the same device. The register clock stays on while the work clock is
used, and when neither has a user any more, both bits are cleared in
one write. I tested it on timer2: turning off the register clock first,
which locked up the board before, worked 200 times in a row. Your
zx297520v3 tables do not use it and their gates behave as before.

As it is your code, please tell me if you would rather have this solved
in another way. And do you know if the zx297520v3 locks up too when bit
0 is cleared while bit 1 is set? If it is like the zx279128s, the router
freezes and you need to power cycle it to make it alive again.

I plan to send v3 when 7.5-rc1 is out.

Best regards,
Navid

