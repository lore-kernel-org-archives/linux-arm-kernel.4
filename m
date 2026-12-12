Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1785606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YcXB18eG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpyYakHi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=; b=YcXB18eGd0lU4v
	zSRtpxI9O5H4Wu3w1wiVQG9hzNtbwYZ2y4+HsgVPujMdDj4H4qQI1ug/GxATrIl6nxsZ1x3jWoLFZ
	lqFURPMUFTgxmxpTPw4dfH+xtOadpjWIUcCInuDSA92zeiDENmNMBu3rSalM6ND+i3RJOfoVqxq3X
	Bqe1ctpdGgtb/YqS6R9+0rFyK7J5ZqbpGOssZ9AMaCiIeVjp5Q52rylOr7PAph0ayYUZ3LbJ1v8Ez
	M+REVwioVT+F6A0om4YT7amCGDpDBcWWDF1zXaDizgrAkklJwUxiViDMtJ4HNE9HewE162EdPpXV+
	fqa9PJHMh2QdWK5MYXrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBPo-00000002H8r-2QH4;
	Sat, 12 Dec 2026 00:56:44 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBPl-00000002H8X-3T4m
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:56:43 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67583c777abso1458804d50.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:56:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797037000; cv=none;
        d=google.com; s=arc-20260327;
        b=VO9ePGk9pXXVDwDWoN4ztclMMmddk47L7rCs2jvuLK87jGxLWgoUBVahrurM4c2WYT
         YZ2s7I0x/w4Bk7cWIFUBiH4fW/56cmrQQVktrVasVLfNfPG1CAYH72Ucj/8YKEwqy9x/
         G/oGzfOXn+LsjFqanIkoXPPqj0dCnGYTNBjnR/MVPXzlzjmtfDQPknor2XdWyLktbVwB
         70o7PWkbIqTiZv2MLSHOtkJyIdkCqBDIzOaiw/G7OwEtXkn8H+NudrguNqgnv68jAQ0C
         xB2jQ/Bx4SLX7DmIgK1+fU7aPqoYtS3rgLAoxktcW8kUK0GY/U4l91agXGn4QLfukrOP
         1fGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        fh=Udfm7mTmUtHfRKDGGUsWUTExfNSutnISgLFwi2daMeQ=;
        b=RsgGAqQvP3k+oJ/f/vomRxtcp+irI1ow2xQUwJqDxjNzivOHgPGgivvagjEwimHjKT
         g9XGQM9uwGC+vvnX0xmZXJ3KiAD1QT1Mh5BbNOiB/1g+AGP3UZkEiyIlxtmAdFFOka/j
         BZ2XqW9ucbee5oqOJBvncRz5ht88JZYJXn0uCsuoKC3jhtOa2t2iR+NBCVhVKGSZAhvz
         5c00HtXC/cAvdVS96ibfY1xWTcq01lWeke/C8sInc5fC/W1g+GbaDstKIXmGpZyURMnp
         wns7cQ/3UhIPrWBaBeMJWrG28Bru6d3sYGQF+Bn/ret+DZtPetc3bvv/gus2t4VB8ElJ
         FkzA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037000; x=1797641800; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=SpyYakHivZDnHTuseQH4bkx3H2p+8fTXw08n7cXJkmnVlabL7r/By4BgSQGL+w0Cve
         FnS0bgghAwA4VQeaRI41fEOOBAzGRehuKStn7XwVW97nCo4lW1AaeBVSsfW0FVqRsy7A
         uWtlwR/N71CECObnID9Yf5PA3MFGS384dPFjHGbd3259ofKDBOBugglaAsy9NnX6L/yP
         eZ/y+k4/ohEv8D8NLl+LFNl53GAHGP4eyqzlIiluasbJQLxyg0FM6lB0JjywWT6IPWm1
         2L786e5pX/wlGY1MLTNLVwEw66h5VXgJsJQnLoQ9oLtcNrnsv0+KXlG4eThsOugGUOHE
         V0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037000; x=1797641800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFg7Lzh2LCqaDDM5+tckIM32nfYItgvZKf7JZV4/PdU=;
        b=UzNyEXfoIHFjEo1xw8mFrgNJL81O/0+ISe3eDquVnzSUZq41tDXIcYayIUMrWLPCSz
         xsrwpabhdakLVU2MtNI983kqz68pwh/qLNIhEQQm6ABPTMlCJZN4D/kkr9Ld718JlcK0
         5ZdhUOpcRK1HVuj2xAeMM7+OEQ5A/x5apyEDwAeUh3MBZJCqfcPwF1HQG7X/cj70FYJZ
         Croc29lC8zATfWYpM5PoWEEK4nF6WjFEZdgX+M/BRNn/OKr/OFS94m7l/gFAHtaTOIw6
         CxDDKBul+241ItVdx2/uhxznT4pTk6NaIMafuujtGVFcXOkM2Lf1DTTpE0j747BF7Lxs
         3JIg==
X-Forwarded-Encrypted: i=1; AL+hErH3naF/fbPCo14R5AOOXNdqGgkrjKS12TGnOuWkUNeC0xUxH/5wnoAcRDcz6OysB4k5YyPAQIh6SEPaUtN+/onz@lists.infradead.org
X-Gm-Message-State: AB4q+uFxelzTjNEfj46SJGq/tEYq5yakOVdeJMtYEcNj9BUGjKTXq9Td
	KHbYlbawxGgloecFwUToqRRa8TxwjYviKcWaQWCG7I4gv88yaiUWGw8A+x93sIFV7VNz44xYBX8
	hsP6DBJhaO5vGejAR+uOZJShG37ofrQ==
X-Gm-Gg: AZFdTZdyH68JNu72/isBBOIF8p2kckKPimU9UsUdTbYrUrcAwRJnDq1UWiCHWhp9xWr
	6KrRW9Jidjcx/mehRoilxoTOSwWVxseg6482ZgOqRm2Nls++lvEIxLsSQBZEWGxVpjKXJB1MYXd
	y1zRGf3tODVX6rrVi1Oxu3yMkfP2XhKbyhBLlVvqPSFTXLGJDxBAiB53U6vZWB4NPIxp+VnR1Se
	VQ1EUwyBGhTrNz1VABcDRXOcv+apMeHKKaUQtdrW1xcuYv3GchxAi/iXmUjBKBZwBLdrStJyDG+
	mSFdpN6zOEEZLgdm1FJQVdS0rr9K1j0eA60cIosUFVJRgft9s7YXRAATdZtPcDUcSFjDSbnjt3m
	CwPgxaJvtGg+uP2kZnB+VrjoDU4E/C18CRuXfQz57QcP2Ua0zXYSD0i0XJBnxaW3GN0CJyixNw5
	35aoDiH3oBSO1xLRvEaWUdYYKlQGG487cNQ7GRQpvUBq3kUsQNsBMOib6DrA==
X-Received: by 2002:a05:690e:4011:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-6805e65fc40mr470225d50.6.1797036999808; Fri, 11 Dec 2026
 16:56:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com> <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
In-Reply-To: <LvYxWYr2RQGcc4T2_oG6ig@gmail.com>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Fri, 11 Dec 2026 18:56:28 -0600
X-Gm-Features: Aa3M54q-7CbsMnhhhZa4M4RleScWZTiRe55GD0l3kebB5KEDvb0jHE50pjODkO0
Message-ID: <CANxy8yQG6rE0F-T8w+vg+8HvPHUCOksKH=d3wOkG+t_quzW+=w@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Andre Przywara <andre.przywara@arm.com>, 
	Paul Kocialkowski <paulk@sys-base.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_165641_875751_E0A9E96D 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 06:31:53PM +0100, Jernej =C5=A0krabec wrote:
> > +/* DCDC6 is not connected */
> > +&reg_dcdc6 {
> > + status =3D "disabled";
> > +};
>
> This node is redundant.

Thanks Jernej, I agree to it.
I will drop the node in v4 and keep only the comment line.

Thanks,
Rajan

