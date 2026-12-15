Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE37606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 22:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YSHVoaJm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkN/F1FF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=; b=YSHVoaJmQREYJD79qdkq6KvnMS
	/fLfi2+3aoj3hCl4TviqZWvGv7LSBJLB4Lg3U2bEfNkQfVm8n5KNATDtSWJe0cteQ1nu/POhFWr1U
	730FnimNfKTlmo4l5z9ozx87lwatWj0bsCyeu0AKM8nqiyadvWqEzQSpziGbmmjCYPeW9T+xy06b7
	QybA2uy80cJwBaoYbQMKDb2VA4mzYjOh3BAj6QinsRs8EMJ62SuzH84xRsSNMQDExspCwKH41kKGB
	kH3+L5XnXsJ6PasqNBn0I/62Dp0dngtdsvRkAf1kY9lTvmjnyCt7AK4m4+dft3WSN8BVvyV40hl0V
	bxQXnAOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbI0-0000000Bky7-2e5N;
	Tue, 15 Dec 2026 22:46:32 +0000
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbHx-0000000Bkxk-380c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 22:46:32 +0000
Received: by mail-yx1-xb131.google.com with SMTP id 956f58d0204a3-680956596cbso1150948d50.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797374788; cv=none;
        d=google.com; s=arc-20260327;
        b=fPdC+Cc7c0ydLe7l2JHUClMiNUlxHBfOWkSyCaSr8lFGnx2iOXZxJFTb9+fBenlEg4
         xXFU0R4GR6Eflv98uKqfgCJ597WrS6i7azLS+/Y7+cHpDHAk7KvUqnSN6p2KxEr9erQ+
         7QsSSYDZl0Em8aM0CC/pHUBRHLeb46C0Q+WmFyTxDAjdWQGDrYlkWkU2ZTDnxxif1gJs
         M9+Ao7NuaBCYlwfsZDRDYg5xGGUB9L2B7w+gBNvu2TPa6IorJ3ff3/ZeHTmm0ihYSE9p
         3kT69hxcOqjPDZW4tIhGA4/pkyp0bZCdqAnZbEiOdUXt5/grrXmH+cU2yJjpyHNOv8JX
         HkhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        fh=isBvYXAEl6JT5Ef8lyLi2n9t9QyJRIuySHGpYpqF208=;
        b=O6UYEkkzcAAnS046JZg50/uIqy9VU5dWwV665m/7HpiIV8mJfvjOoZ3r82SbuEudd+
         PBo5PesiHiPQNl7Mww4WIfyiN/N7NZ3eGoNRq5bywVgY6TEWfNqjvvROTsLzYNcOYLEJ
         lsyFONZNkCOAB7GhUpq4WD3Ohp7yJ9XBfwPTa7kYPV+GPIuH2wxiKh12IWapMil8+6iu
         uNz3O0iTw0k5YOp9wGidvg+NIo0t90v02/NZKfjTIBgimsXLHEcbJ26tKoEEW9mCnwDD
         8GL7NzkDSAD3SLYc6k/bDYrkLRFUUFanGDTCYvFHfoIVyuM1QNSGeZMyRJZQ6yukvnB1
         xKMA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374788; x=1797979588; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=YkN/F1FFAOUmmNbJc1d5GyBZZ0t3P+iBAqAUVEA5HAkduo27JdS8N9hLr1WPWnxSB4
         l65oTrsMZomFDkimOVK2RPs7tHmkVSznLvQBC0n1i1DnogkLcrO7p6iA7EmfDCRD0ENe
         0vYKsGwqaHDqBclw5tnqek1BrO/UrZx81FrzS8EW0nkKAffd5mxINeKKTZESYrL7jRdb
         qxY9y6ejgY3ItsA3Wp4aAqui+iH99GQh62GEx8CAc8/COby64wsNrygVXxtdwkWfch5P
         wpBgtWGFq0YIAA45vsPgqRKegTHVT1nW+ex966wrseupfcgKEnSX2d379hllJl/Zla3b
         s+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374788; x=1797979588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=VoWqbqO2LFPbLm+lgKzYjfHjrVTe0T55U0GsAYvU/IxYrMl0im1w98XIWDRmQp2+aG
         J8lQayLxaGI2WRJ0dwiGElznU1SB2weHVGBs9pWXHB/Nf3NhGyGBjk9rWknYr92UpwuI
         oSvE+8MG0E8HnWkUFu9MyA49LW084rbu28SsLFjdEtIKH7hPifla1hWxuCo9nqQ7Y708
         IbkgEYSTQn56GF5G2ZVvMkifJxTPChfY92OfkNQhbtkTrplpdtCdDsENDhMTwECgzjPb
         40J6vfCrqEI2nZY21z1R35D/yeiiBZOJ4ZBRyfjcOmVU5cbH16ETVreU9ZOj0LcKMHrV
         /oTw==
X-Forwarded-Encrypted: i=1; AL+hErHVRS7a2LYc0xs1FQGXowNauYByXm5kes8nDLvulGzPXU4+Wqn37zinsWpTeamakt5ZgvrV/7OafMIGnFMvT0HE@lists.infradead.org
X-Gm-Message-State: AB4q+uHI6REdx9UeTWTEIdsy3zRJIZqImQPceuDD9y6dkLtlMSa0kjxu
	rnB0l2wLO+fqPpM3uf90BhzRrm9+HW4NB5EmR4bTUjDAVRm+hupO0LJCvy/BsNKQu9RKwpPP5vx
	bWMEy/UpyFsgBhST4DVtYbiHTMewI/YxVWCLv
X-Gm-Gg: AZFdTZeztImjbN/tELq9ke5sE7ZY/8DvxOlN9q2pxw18tbS//OwAfZTQgSTMxGd2IQ3
	CzwFV4hXH5ikukF6pj+fQUHhXdsrKSE9OXTKa/zUuyBZT4wueuO5b2UwTADGLJKrSpzJLnTCVcz
	RCQ/l4emn7e9vv+M7xl5/Hve08ejZpd0fstQj6oZrwYnRtTlZAUYhAAROza/P5J6O4aokrW2OsR
	oecq69WLpCA2Qqzff+WmWmYfh9Xn6+k4T6Wf493wh1bm9o8Or09IAYEmp2OUlMj69o/EdL+RUhP
	Iz37vSwIF5mRp7G/L69et7f4GqktBcAEyuogs0wjqK5fhdwV3f6VYcBbb1MUqBcUbXicTt4uiWY
	COI9W9+kFe7IIzX87TFXb7YAMyLI/0kn3U+rFMXi7Bj/y3K1CV5mmn6gtKKF139SoAQTBrsxvG0
	A6yflUpw==
X-Received: by 2002:a05:690e:47dd:10b0:67d:eb6d:7421 with SMTP id
 956f58d0204a3-680a45206a4mr191869d50.88.1797374787849; Tue, 15 Dec 2026
 14:46:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
 <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com> <20261215-handclap-choking-96fa99fa0ca7@spud>
In-Reply-To: <20261215-handclap-choking-96fa99fa0ca7@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Wed, 16 Dec 2026 04:16:16 +0530
X-Gm-Features: Aa3M54rF5_6tZr_XJSdDAuvhS26vbrp3uuY4ktxxk0p8tO3mKxTyHqaDUVmkJOs
Message-ID: <CAMFFDGh-o53xgBtgikKpHm4B3NE-cB2aWcxgpqixmBpcrofcHw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144629_811066_E0B1067E 
X-CRM114-Status: GOOD (  11.64  )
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

> Secondly, this is fine to keep if there is a user and as required if it
> is always present. It's actually preferred to be as complete as
> possible.

Thanks, Conor. I'll keep aspeed,scu required in the next revision.
The current lab driver uses the SCU phandle to control the CM3 enable
and reset bits and to program the SSP DDR window. I'll explain that
in the binding commit message.

> That said, if this scu controls the SSP, does that mean linux also
> should control the clocks etc of this device?

The lab driver starts and stops the CM3 through SCUA00 on the
B650D4U. Those tests used the board's existing boot-time clock
configuration. I haven't established whether the SSP has a separate
clock gate that Linux needs to manage. I'll check that before
finalizing the binding. If Linux needs to manage a separate clock
input, I'll describe it in the binding and use the clock framework.

Thanks,
Prasanth

