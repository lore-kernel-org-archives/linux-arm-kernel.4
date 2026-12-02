Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41BA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLxqYuCT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ur4qC2D9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=; b=HLxqYuCTIbvq4AXsuZwRtMBLSB
	0+U5hx91t2Dv9+OQtUa9xUMrMS+38cO63LVQ5x5S/RzcaFHD1O77aUG0UjhiNiWlKAvtWx8/Mil59
	9ZgeuXdYmL6GBboT8boXzbSMKCeWPCJNjGESb6SYvclwESi++2ZRmzLcD7z+Wdtre5+iQL4aVRuMS
	45DlSXEzl1fd2RRrII1/BPr4pUlmcIxwzyrozV8HQRaFqxPuV7KwX0hQ3GAkTAnLpNLoK3xzMcsER
	kgB/n1wfGIX3sXt7KYk+FMm4c6zSrpbDzmV4F05Rvchv+9wles/XTxXrEE0Fb/qE1UCI7xdtpaXsK
	NcE02CZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmEZ-0000000BxlZ-2dPA;
	Wed, 02 Dec 2026 15:27:03 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmEX-0000000BxkX-0eig
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:27:02 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a358881793so7069760f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 07:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225219; x=1796830019; darn=lists.infradead.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=Ur4qC2D9Vzps3z5x/4RmSbKt37ybdu7wnv9ViPf5J1twBwuliOydNJt9MebJts+fZd
         BHM/bgvjGx0rsvxZoJ5fYPb21S9Vffyk18DsvzWH2W5ITbrniikC7XDHljiVupleYLyO
         31M4erNRQ+yIXHjMGCLhdcFywxPpNIw8PQ3UOp07YXBoYPswqeIzlXvWcRLQwn778i6m
         YN1N0aZ6ZFPzKA8pVWDpN0gE5Z0kgFYBluGGrWYGK/1ypAZh3L87vO9eXidGHHbcfNE8
         14kPncb0ywN+DofaAd5QNPD7b9602DhGneEZLY+OFk4ZOAwWsVAdM5FSpDMi04dg1MDX
         QLbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225219; x=1796830019;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=R3Q1je8b4cX/dEfn1/gBrqFL29zgkT0C8QyAMDUc9qmSp9AYkg3i+H+F6oCwLpiHx+
         XsBBnFGvu4o8oab0l3j7OVbbwOqoEwuYwofNSyBqQ3lptuW4NM/cxkpTEvJlcqPCk8XY
         CKc6/P1T4lizK8/wvSN5l3vEFA4J+Uwxf4HhyUl5fCjSYUuUFp0nIBbwh/KN5i0jS9Kp
         01RLBCuDePGYEVaQ2M3WS79LFdLo8YGhuA7SH7jJ3e+LdIsrjTUGssRkpHpQv7SPHeyF
         6YRPfQPxKjp1An1G41DniW2q4Z3opcR+kHKffw46aIwkUYclaebdQ7Pc8ygYfAxMUydy
         KAHQ==
X-Forwarded-Encrypted: i=1; AL+hErGWn8cg90/DZAoS4QCB5NAwX1PuHFH+wSnWRxbiMwzu/Ec5WNokTRbW9Ao2ziiukBLK7eBu2xiJIFwzUwPjXBmW@lists.infradead.org
X-Gm-Message-State: APuU4Z/6I4PocD8IU9ZF6010WQuulMOI2TCvsHD8FLkl2TZ31hg51tad
	ypynJYNNxlGv/EXMnUlj2dt6UCzxnCeKylxFccZRpggLyx7Rhr6yH75G
X-Gm-Gg: AZFdTZdNiXeTF8UFaBvABkewM/veH1AHrfvwmRq/amnvJp7KxonEVt2x2ya2IMIYHXq
	a/J6mqpMhoY/fpoohgppns+C0OCp2G3lZ4cj8LH0tOKxjLdF5KSq3UJErf3fMorU1fpOM7DZYV7
	fMiOM8lbH8j8ajisHcGuQwheFFpFLA0MugTcuRFNHfZLLAtyX9k3fpAb5b3s4Ul8317/IIPHOIq
	eEsj41dUjpUtv1bA7HU4IyggTvEojcbhXWH7oW5/NotDNna5z2pEBSCKTP8CI5UpmrTaGUdMR0A
	HegeKw3qtFc+Rn94DORlN/U0CjshiTNbj9cg/9Y7UV7Xemwkzpqs0VJSyo1fh3jVTO3LHNZNnhK
	kjul5ypIg7GZhUBqnu1w4K+CgtvuPfrXVk8AU2PyPmrNb9YHJuY4eKLUbiyij3Ef9uJdlVDKT4E
	J1PJxkHm582ezLUfgo/QRelXHFgSxz2UmatxLarJIRbY1XIOPtvifBQUqZX7QnQ0S96EIeifrOh
	sxAoyT/L1jp49NFllePdKWj5rdZ4ghHk8rOlEoczPTfMzl5IwpICZMYTimsQc+HubZZpFTEz/yt
	VYYlNMvQarrXGXpImhwbkqUcxNPicKJwrQ6jXmLIeFbW095NEDh9h0RdwpMp9LqgQuHH7dNjM1k
	IdGsTYYZI90Gz8MfO+kzWfsHj2QNL6k+Pj/nI5bWYSSGky22Up+m/3bpT1mOSUj7tOErSyAkM1d
	hQBZU1llD9cVU5iWegjsrj5J9N6DHGNi8s7RAD7nHT8OvcP90aleDf+jT5n+RK5BuB/yCQAVP+9
	7xy14GDQqhlI3A1FjehtdYEqQVAd+5BvSn3KgtB9gug5wgl0Y5/KBxmgAg1XdFX
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr71067351f8f.46.1796225218914;
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-48-93.dynamic.telemach.net. [77.38.48.93])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm80646752f8f.11.2026.12.02.07.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Subject: Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Wed, 02 Dec 2026 16:26:57 +0100
Message-ID: <FAd1yRacTxWZWCQiF0QQjg@gmail.com>
In-Reply-To: <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
 <KlrStotqSi2pajqlEaiobw@gmail.com>
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_072701_207591_4C7AD487 
X-CRM114-Status: GOOD (  15.88  )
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne torek, 1. december 2026 ob 18:38:02 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar napisal(a):
> Hi Jernej,
>=20
> On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> > Which part of stop sending patch series you didn't understand?
> >
> > Nothing of this will land in v7.4.
>=20
> I am looking through my e-mails (me, the actual person, not any LLM)
> and I am not seeing any such message in my inbox. If I missed this or
> I accidentally deleted this e-mail, my apologies - it was not
> intentional.
>=20
> If you would like this to be dropped, I can re-send later. There were
> also a few other things I was working on vetting; if you'd prefer I
> hold off on those too, no issues there.
>=20

https://lore.kernel.org/linux-sunxi/dc39a5fb6768ad667c79f004f3ff505ee12fa76=
0.camel@d-silva.org/T/#m679af3737f6ad2ce3ae21ba3f18ed3f349f0f888

Jernej

> Thank you,
> Arun
>=20





