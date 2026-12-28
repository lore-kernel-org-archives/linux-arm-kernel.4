Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E960606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e8W7zGUD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/gJViXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=; b=e8W7zGUDhaR5LQi6747HHB9aI2
	Pxyy4D0GN5lE0UKCouTM7gSKlAdPFnUTrdRtrEtBaWf/ub8Vy6HOvlEWAeMxUd25AN8/m5owHNwx+
	2y8PFuv+yA9oZBnzA1OhKzx+FU7M9btEFPP9Ij4aMWS6qt8x2UKiad6N1WC2CZetA330AvTz/wKFC
	j0eOsGEF2UGR+QNc1JfECwoEMwTVCCq8GRHnWL4nq0Q0CfMvdJ96q8LOOxm2GZGce8pueCf+kO73X
	cxpGvRpzW8Neic9tYY563sWb3c35B97NS1WfmAozInkF/SKHBsp40Sg2w5NKDdVbHykHPtMpnr7i+
	9B2ZZGEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBIL-00000002Pso-3QJ1;
	Mon, 28 Dec 2026 14:01:49 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBIJ-00000002Pru-24zz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:01:49 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38a456f1491so2242076eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 06:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466506; x=1799071306; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=;
        b=w/gJViXff7SB1QfRuXRn5opMjE6rexjp1a29EICp+KS5txjolMVTE/ZmlOqRivUlwu
         zRSYx6qagOwdYNG8QDkBTzmzykcQqMXeKM8qF19Hv5I4pWU4Ij2KKgpkGHy0i+Vc6PkO
         Em/KBoELKQI+/9PG+TWGEGpofLOu+OPB5L7QJqaHwQPGnpcmj1k6Z1G5SiaBoF0c9nsF
         aAhBfboN9cCvmIRTuZz3zVZAff979oR860AwblselpSLwMemUGh3psg3WlPpksRhwj5L
         yimklw63Xo6U5iW7Z/bGrSO/rZfiPtddS3MG2ZzDqjGZ4l70LxVFurjNbFOhI8sOcPNQ
         q5GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466506; x=1799071306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf4pkyrmQCRENbaSvn6GP4jsDANe06NvRqFDwj9mJdU=;
        b=fkeE7NNMZYU+BHtXjO9CQOQnYtCLoUaLSHZeXaRMTjD65DUJFaaixBXdpc2c11uyFR
         QgUbgMFPlz10cfMYAvMJ5fAOPgUZhG9Zq4Xtu8Mktxt/JwAOa4DDp/boTj5n5HAuolPi
         +pYj2A1j/D0FGqII3CyduGsVDbs4btGtRF7xKPQe9glgTlG7cTLUYjPL9plbdhvpYwyP
         IaIC5PEePDmfQ9VzY398hIlV8vnJdXPYEuZjo/BRz2/K1t/LWxvJW1ndE4ECuU+y0WEc
         oGGoBrJKsxODDA1zYFMfkOAJ6Q8GRGA3I/g0POQuiqXX5lxUuo3NWe7PRTDLouiktI2B
         0NAQ==
X-Forwarded-Encrypted: i=1; AL+hErGtw/F+LOsZsFY2mmUZBRJ/NOSwokohPTD5SeL7dCO5WtrKe7TiABofdaISXTQkecmpVwVrCT6x1OjnMiS5EVBY@lists.infradead.org
X-Gm-Message-State: AB4q+uE4bOoYnsZ7EeFWw1WV1qAMqvclbTnxr4fYjnoA63TsSk6R4FcH
	30Us8tbScwYidPlyQs0sgug91aeXNHAA2ili96LUbAn5LFg0uWWmkYhd
X-Gm-Gg: AZFdTZdrh8kYf3UCqiZK1KxoT9Bewq6wroRTwIeA27E1e++HLNX98N1vbVKQCiIWiF6
	x+yIoi3FtmGN+/wG51mFcZrPycvgh6pW/sFseQ9dYLwqCQ18eZb7B1vC56comMJ1MX2UVOlykDF
	GQSIXDxTRjWe8fRY3ZpgguK5LMso3h15p9OU2sADIO+2JBUJZVXN0F4AhtaTpHNNEKBbF7AYW0x
	2RKNCLTULU0irsZ/d8FiMFkX6e8AT1RWWSRSBWvhHV55I3sNTAcqLDuQHvqnybllxB+zm2BN49U
	dsXBbqFRFuy99/+drK86hyibslVReILs7653GSXOssYlCGTvH7WNsxJOyZqhe5bExy42ZGgU3c2
	dH3vNSY8H9wFYMdQopizSPYgsu0h7UZCEQtp6FBfv/DeanJjL7qiHX6zyLyiMHQvPt+SqdFpEMB
	qRNWE1jUsHM+KR58i6bbyg/qfxOiJ6X35GIaRWuyLT1DcZ5NPAU/KvT0ApNTsV3N5St7XgZIfGH
	4la9MoDHyrYGYJrqebdYGZPyS3EeZaPYgOd/lEKnpvLitaNOvbBeI0CZrKD/vkLNZn/mF0zWV/7
	BPFRRgL1Bx/EbgNVT/bxel8Qt9AZ5uSU6uUiPUbv+C4+W9RYwImP2P+rtIzt8t1nJztXv4FTQG4
	wRG8YrGclbrU=
X-Received: by 2002:a05:7301:1293:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38d472d5fe9mr8679286eec.6.1798466506058;
        Mon, 28 Dec 2026 06:01:46 -0800 (PST)
Received: from gmail.com (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm44751878eec.27.2026.12.28.06.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:01:45 -0800 (PST)
Date: Mon, 28 Dec 2026 22:01:38 +0800
From: Gris Ge <cnfourt@gmail.com>
To: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	stable@vger.kernel.org, shayne.chen@mediatek.com,
	sean.wang@mediatek.com, mingyen.hsieh@mediatek.com,
	lucid_duck@justthetip.ca, yu-ching.liu@mediatek.com,
	leon.yen@mediatek.com, linux-wireless@vger.kernel.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
Message-ID: <azJrwjyrIkxkaK5I@gmail.com>
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ICa7CxnvZAbNmUVK"
Content-Disposition: inline
In-Reply-To: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
X-PGP-Key: https://keys.openpgp.org/vks/v1/by-fingerprint/48FD6FAE515A77B48436821C8789567B8715CEBC
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_060147_544167_B40C1AEF 
X-CRM114-Status: GOOD (  11.55  )
X-Spam-Score: 0.6 (/)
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ICa7CxnvZAbNmUVK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
>
> Adding one more data point, this time on aarch64.
>   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1-Ubuntu
>   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/12/2026
>   Workqueue: phy0 mt7925_csa_work [mt7925_common]
>
> Vincent

Hi Vincent,

The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
backported wifi patches from 7.1+.

Anyway, nbd has my patch merged into his/her branch:
https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83d78ae5e8f

So I would assume it is on its track to upstream. And the linux-stable robot
will backport to 7.1+ as stated in commit message.

--
Gris Ge

--ICa7CxnvZAbNmUVK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEESP1vrlFad7SENoIch4lWe4cVzrwFAmsya8IACgkQh4lWe4cV
zrxaxRAA3uFdVt2ExYioxTfoPBVX/+k63AMTJqC6NeyhnvQM/qNzEKI8fjjsRMYt
j0fZJuD1JNQbl4fwX0HtZJ5tiil2L50PXwcwOQnvEKxvyaHtdlDv2CeJzZr1Ehm9
G1eganqPCXVyctQTzhZCn4lKNkHp8tyLGludlQKkrnRWoQdyiW/P5e6/mmAYksoV
ocA9eFK6qbKZlu96z51zmYQiSa0fqUUelmXBPcYJaON7dbfqIcoi7sme7E7v75us
xXWIU3eoEubBNI+141SJVwCggXJJ9zui9FxGTtWbd2JK/4AGl3Ow9yJ9L5eoOfVu
RAJv6LsO/eebCfNRdLS9qX3KphNmXgUY2xxSPVhzCoKemB8fbk8Ok76EvuutFEps
LXrfVg2j5Z0z3xLFt6WGZK6+OLxaBrqLrF3+iRoaGiBqavjsLsfe2SnwqMPkZZBp
y18/1NEkwLjKveBCV06cAH0rApW8ohdTxgtn8nbz3FvQ+54fd0z8jxm9WdQsN5jM
FhfUyWQ6MTcyYEJbvigrS0z03lG7d0OcNCed1hgT519VjwDaqAOg7u7GRn54z+aj
vQEeKNe8PAbwolzIU2YtKs1ppSQl6s5hfnuvZP/ArA1kQEWr5biDfJYLrulfstSo
qfLIWz3BK1EOao21tOLrVFhSu1BbD0FO0ycxIvR6kZbt0+B6TjQ=
=2XNJ
-----END PGP SIGNATURE-----

--ICa7CxnvZAbNmUVK--

