Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09885606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=20YoigIO;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bu2FKMp3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GgVQe6zZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=; b=20YoigIOrPUnYS
	eQ/Zn3FfnyoTHwb+0eGE3ENmGnyccqbFViYXHAHWWEUvYa6i6n94l41pMljDZ+qPL5SVK768/dEmo
	kub2+5rdAF2BK1anB6BVp2LCI9qDsTP2Lq1rUCFqsLTrRusAbCM4qdkcOJMTvTd9oHULRB2wme/sX
	luW2khAXv/yAnzHKwVF+DCS04VUm/wJbfzt43UduEM41zHqQ6vp8nZ7v3YUuyhwTXvdkpU3B4GQde
	6bLqrFUJ/ezSM6XiNFjFQJicMVwkNI08NQsQv8KPG2g/wuMUg8fIypG9Px47aX2AviS0Rk0X4Sp7w
	+pb8/nbJ9zEplQ7WazGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLJC-00000002xUz-3aYy;
	Sat, 12 Dec 2026 11:30:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLJ9-00000002xUB-0IlF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:30:32 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Wm32983219
	for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 11:30:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=; b=bu2FKMp3tqAW6WMf
	uZPmrllBw4lr+XW7vSTjRn/0ruFZ2CtOmpA6EDHmiUJCityfeQgApXaYgZVR04HF
	Srr+dtQ+GO/J/V4glKQWiit21GLQpIp8ruWMKnOtmAnhsFqXTnFPb/lAs98qOZeH
	qksxgxWTs1aPNMYvDueqODmg/3KrwvckwbVNtaJ/UEKWIO9brZikyjv8WcqKmLgB
	AqKpR12uSGIsMXka6utfTx+MXZOT7HFg3LxonEmQr1GSFT5BQBuSDWXRa0yErSbz
	PbdtFj/h3S9rfUjI+zCrEYgUUGMMfuTOJ3Krw09AWh7Luty73AJFRjpcq3WiwZW3
	73/bEg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh8m28-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 11:30:29 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1303678a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 03:30:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797075028; cv=none;
        d=google.com; s=arc-20260327;
        b=k8bdvYtovvq0UNDA2gtltCPXUGBybHQigyrOEMsAJATNUZYE+Sd+PmbcKqATyCfHky
         Bvw0sQkQUTlP1HiW3wiZsSfTeZUhc5FZysZs23QTDc4B2YLB7FBkU8AJ2BMa6SvAmATJ
         JyM7Jw5Alxv5xD+Zw9q2Qk/HQPovuE1Vp2piJB7s75PpIJcuSxw8Px+FWOtLBmAXWZMh
         POcpw5NFni0s/6yilFtVgjUZNIea39yVAs30jnPng8E4WUlIVYmiwYjkDzJnggz2InSC
         UY3Hlk8xBy0YDi2EfEOKKweQpdjw1pLetWPqNviPGOSG6YYh8IE148U2Cn4DCSGFxhJo
         YTGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        fh=jgcBbQqtJGscE3FBN6JFOmNJ0tAcSgQ9cJsPa3i04wU=;
        b=mUAGm7deOtuji8UnQookX704kRdyfv5fQwYSrT9yuUPt8ZIyLs6fSpdqJ7x6ZKFMNq
         Yq7YWI8hXD318mUqOKBJUSHmLVoKR25gkvmBIU8wp9ibUfLg1YPK+CrysiS8wailcJ72
         f27LupoN1HJolcrC23Y92GC7AMaKAZJoUSfzpZ3Ljw0fiEc47MltotsGzr/uYdZEgvuf
         LktV6UlQRhEim5xJtXwi5fKUKGxo/99DkgNSEN+lGGihoanYZgnSoIByKRUjOAgNj984
         XzLSBgKhacb0SoH3SbHNPX8KxanNH+tFeVnCU82sa5kbjJggC/FAxE9PNe2xGlKUgBVj
         OuIQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797075028; x=1797679828; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        b=GgVQe6zZNC3e/RQ7DKA+UAVA5en7FjeVYufbjME6lPkuptdxGFThA7u6tCVT0q11UH
         oPZ2b4kIBB05MCEl/QeT/KXvueoa36ejBYWtD4POrosJDnaOEbSyiJB2nK3t15wOJWgU
         YRmhi6dCaBc8GZljnPDfVZG6XGuKZYO+8jjHT6x5zk0xbMvWYxuJy4Xx+oYrnKwirq84
         ojOtMpJGwnyafz+iyQ8ENX+JThavXgAFLVlqJw6bPTOSGy05Zl5oYnCC9IviARkrHAoh
         M3iSIQh19mzaCMPk+XO4PzULv+RuiYyC2DZO+FESkMUrU5KRcu3bOhQ20Y5cg82zRNO3
         OQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797075028; x=1797679828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PWHyBmdKQ2pmxBw8E04jJ3/XrdBB53Fp3ahCrHDE6xs=;
        b=JE61qVwBAFV7ESaYPfa5lkVwvdK/acWMNyVmZWXiErZqxiAHRR9MAohdbBArfQnu0U
         eRBIgaU6sX+Jx9btpZ2S+Flc/xI0vPbHmIw5/bIzI53YGU114CotaqaM8y3U1nmkjjmm
         qqzrLkZgm2+htr8F+EusdObQeJNTrXxnn8/ohHlKlgLpsQkJlkgU7xm4NaRjAr4n87qu
         5+Vbwe4rytwAO1FFcNkDXDVRzIohF5uD2N6aDa2kGVx1ZDlSw7xISaFsZaxK6ndQdnBH
         uBN0wVb9WQwgMcLaKrvplUsMwGHhyfeXLWnoKsUsCeMNz7c04HKEfkwe3TCTHDYheGi/
         CoNg==
X-Forwarded-Encrypted: i=1; AL+hErEXSias/49EPpPXXuYy/A0w5Oo0hHniFDj/WKALckylnfN9H4ia+sGmist/5FjhrmAZ79NpRXj8JTGpGnxYW5W0@lists.infradead.org
X-Gm-Message-State: APuU4Z8cx++CVAetcTIeF0Vdavo+dKN16eUEhEvRFSwH7nYvBy9RIdqs
	6zVJkxffk4t02NbhtvaM7fi72zfJMlxEFMw9sr4lU+2zPkaGFFReWS6avv2wOs7m317QNJLPsat
	1s99aHig4kkLs+lleSKGuPJ/SaSyhHG1+G//FZ+ksOBmFRCKwyJ2sBDb7fauuMF3fBblAZ7ZoMs
	MHofAh8zr861ui/DlU1DfOadMCuG5W1j8Nv9JbJ+HrNNhEEWIWuZba
X-Gm-Gg: AZFdTZeYa1QhZZIkFDMIFcUtEmb9tSULi7He75q9M+20ZBGBAChMYima5OqPMNhnScg
	I3y/lzqtbSPhhljFieU4MqTt5k7PvekeNjeDjjtdCCXIg+AXmeYTHgH9k2D+wEXrCMsWtAuwuiq
	mZLLA1NvBBhf9MCunanz/zKnSi33/tVYvlFgRNhM8cTO/Piae+N6v1Y4tx/VkkiMXh71HF
X-Received: by 2002:a05:6a20:7d8a:b0:41d:f389:7744 with SMTP id adf61e73a8af0-42341619447mr515719637.36.1797075028144;
        Sat, 12 Dec 2026 03:30:28 -0800 (PST)
X-Received: by 2002:a05:6a20:7d8a:b0:41d:f389:7744 with SMTP id
 adf61e73a8af0-42341619447mr515683637.36.1797075027564; Sat, 12 Dec 2026
 03:30:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
 <axsFEJe0WMpfkRtH@google.com> <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
 <axyS6z5thLT99u0h@google.com>
In-Reply-To: <axyS6z5thLT99u0h@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 12:30:15 +0100
X-Gm-Features: Aa3M54oG8i_G_t202fbp2ZVgb7pCgv2AfgroYTzt_23V0brLy58n1p-8Ok2o-Zg
Message-ID: <CAPx+jO8NzXegYghn5EB2_HKYDANHBBxDDj7qpVAGRqcgg-irZw@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0NSBTYWx0ZWRfX1uwUYxYVy9CM
 fGk8rHjgH3a1sCJtVv0/84Un8f+beNm/0pUp+FxOrqcXgjk5l+7+ytYPzAvBof8TC8b6PdZ3UdY
 k1JkXFQIW/nXsw3T6ottemB6JbBw46M9WZcgPJomRWj9yHYX/k+ezZTxrF/RF/trBWZJRdN7tTl
 XNhVH7OCnU40aqxtlRY295WkaNORkWfcW8t/fErf9E+piIiG6BjPemeDoxv5GKFuYevlZqEoagA
 iZEa8ZzGYLdBj2CUrDtNiIXEBp8dw5eBIK46S14wtVcgB7D/0t20wGFIYsU+v+Kqgr9TTr+6Xkb
 jB9unsuJnp0uo6TsbkUb43FmXqpdg0p/wEr+v06vOqV9Rl8PNSU7DP0yFVvfFEVZud5QXJdNS+o
 JVXapo8XyC1rOSGa+StlArvMNz5kdB92ceQnEAgN87nYd4Yp/znwUWb5uGmvV9e9PSHDI+6St9F
 1xuz4PVCie1r1BmH5gA==
X-Proofpoint-GUID: 4wYS_FTdRpVBrZe0g6hpFym0fozT0XuX
X-Proofpoint-ORIG-GUID: 4wYS_FTdRpVBrZe0g6hpFym0fozT0XuX
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d3055 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=cm27Pg_UAAAA:8 a=LUV0FBgvgUD8V-vLLwYA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0NSBTYWx0ZWRfX0za8L/u3wERX
 GjQ4m8ccE7wkomEJaXHF1LAQeSxNISP95HGs3dNq4h/4cHww8JhsOBovn2Uw/WtwgaTCET132zi
 kBl1Bh10ka4as14NXJjIGHSP2NUKu7o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_033031_234082_8130D943 
X-CRM114-Status: GOOD (  52.50  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 1:18=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Ulf,
>
> On Fri, Dec 11, 2026 at 11:55:19AM +0100, Ulf Hansson wrote:
> > On Thu, Dec 10, 2026 at 9:01=E2=80=AFPM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > Hi Ulf,
> > >
> > > On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > > > On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@c=
hromium.org> wrote:
> > > > >
> > > > > The Central Power Manager (CPM) is a co-processor on the Google T=
ensor
> > > > > SoCs, as used on Pixel phones. Among other features, CPM manages =
most of
> > > > > the power domains on these SoCs. We talk to the CPM over a pair o=
f
> > > > > mailboxes, and we hide many of these details beneath a
> > > > > cpm_send_message() API.
> > > > >
> > > > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > > > (SSWRP). SSWRPs and their sub-domains can be powered on and off b=
y
> > > > > interfacing with the Local Power and Clock Manager (LPCM) associa=
ted
> > > > > with each SSWRP. Thus, the power-domain mapping tends to consist =
of a
> > > > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings=
 are
> > > > > complicated enough we simply expose a single "power domain ID" in=
 the
> > > > > device tree binding, and figure out the rest of the details by pe=
r-SoC
> > > > > tables.
> > > > >
> > > > > Most of the complexity in this driver is in the hardware tables, =
and the
> > > > > mappings between domains.
> > > > >
> > > > > Because it may be useful both for reviewers familiar with the dow=
nstream
> > > > > Linux support for these devices, or for future developers looking=
 at
> > > > > adapting/improving/adding further features later on, it's worth n=
oting
> > > > > some major deviations from the downstream drivers:
> > > > >
> > > > >  * Use auxiliary_bus. The whole CPM-interface structure was rewor=
ked for
> > > > >    upstream Linux, so rather than a bunch of DT nodes and platfor=
m
> > > > >    devices, most/all CPM services are simply instantiated as auxi=
liary
> > > > >    devices from the CPM driver, and share the same CPM DT node.
> > > > >
> > > > >  * As a corollary to the DT restructuring: we eliminate the use o=
f
> > > > >    per-domain DT nodes. Downstream DTs would describe each power =
domain
> > > > >    as its own node (with #power-domain-cells =3D <0>), and a vari=
ety of
> > > > >    custom DT properties ("irq-safe", "always-on"). These are all =
encoded
> > > > >    in the driver's per-SoC tables instead, and devices simply use=
 a
> > > > >    single cell (power domain ID) to refer to which domain they us=
e.
> > > > >
> > > > >  * Use devm more heavily
> > > > >
> > > > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization t=
o avoid
> > > > >    excessive power-on latency during system resume. It required u=
nsound
> > > > >    overrides to basic genpd functionality. I assume it should be
> > > > >    replaced by more aggressive use of direct-complete eventually.
> > > > >
> > > > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > > > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > > > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually us=
ed
> > > > >    downstream.
> > > > >
> > > > >  * Drop debugfs test helpers
> > > > >
> > > > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during s=
ystem
> > > > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP=
 to the
> > > > >    SSWRP_AOC domain. This domain is for an "Always On Compute" su=
bsystem
> > > > >    on the SoC, but it also can be powered off temporarily for res=
et or
> > > > >    similar. Any drivers for this component should simply manage i=
ts
> > > > >    wakeup status properly, to ensure it stays "on" in the appropr=
iate
> > > > >    system suspend states.
> > > > >
> > > > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > > > ---
> > > > >
> > > > > Changes in v2:
> > > > >  * Move pmdomain per-SoC info from .h to .c file
> > > > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > > > >  * Restructure pmdomain SoC tables for simplicity and readability
> > > > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callbac=
k(),
> > > > >    ...)
> > >
> > >
> > > > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pm=
domain/google/cpm-power-lga.c
> > > > > new file mode 100644
> > > >
> > > > [...]
> > > >
> > > > > +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> > > > > +       [PD_SSWRP_AOC] =3D {
> > > > > +               .name =3D "sswrp-aoc-pd",
> > > > > +               .type =3D CPM_PD_LPB,
> > > > > +               .lpb_id =3D LPB_ID_AOC,
> > > > > +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> > > > > +               .on_at_init =3D true,
> > > > > +       },
> > > > > +       [PD_AOC_CORE] =3D {
> > > > > +               .name =3D "aoc-core-pd",
> > > > > +               .type =3D CPM_PD_LPCM,
> > > > > +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> > > > > +               .subdomain_id =3D SUB_AOC_CORE,
> > > > > +               .on_at_init =3D true,
> > > > > +               .parent_id =3D PD_SSWRP_AOC,
> > > >
> > > > I think it's better to model the PM domain hierarchy properly with
> > > > separate PM domains/genpds.
> > >
> > > To be clear, I think I'm already doing this? See how cpm-power.c
> > > registers all domains (pm_genpd_init()) and then for those with
> > > .parent_id, locates the proper parent and calls
> > > pm_genpd_add_subdomain().
> > >
> > > > Moreover, we have generic power domain DT
> > > > bindings to use to describe parent/childs domains, I think it would=
 be
> > > > better to use them rather than hard coding them here.
> > >
> > > May I ask: why? It feels like this complicates things (see below), an=
d
> > > I'm not sure where it really reduces hard coding or makes things more
> > > flexible -- we need fairly large tables of fixed per-SoC details in
> > > either case, but now we need to split them across DT and driver, and
> > > avoid any mismatches.
> > >
> > > Is the main advantage in utilizing shared registration code (at the
> > > expense of a more complex DT binding)?
> >
> > By describing them in DT, we can allow fw_devlink to see them and all
> > that comes with it.
>
> What are those benefits? Notably, I think you're not actually suggesting
> a new 'struct device' in here, and fw_devlink only operates at that
> level. So I don't think there are any new devlinks here that didn't
> already exist.

Genpd creates them for child nodes, but doesn't pay attention to
power-domains-child-ids, yet.

I was mostly thinking from a consumer point of view. I guess there
must be some consumers of these child power domains, right?

>
> > > > Please see the power-domains-child-ids DT property along with the
> > > > genpd of helper function of_genpd_add_child_ids().
> > >
> > > I'm not sure if I understand your full suggestion, so I'd like to map
> > > out what I'm interpreting, and see whether the implications make sens=
e.
> > >
> > > For the DT: it currently looks like:
> > >
> > >         cpm: power-controller {
> > >                 compatible =3D "google,lga-cpm";
> > >                 #power-domain-cells =3D <1>;
> > >                 #clock-cells =3D <1>;
> > >                 ...
> > >                 // potentially future additions, where CPM may contro=
l
> > >                 // an external PMIC or other components:
> > >                 pmic {
> > >                         ...
> > >                         regulators { ... };
> > >                         ...
> > >                 };
> > >         };
> > >
> > > I think you're essentially requesting:
> > >
> > >         cpm: system-controller {
> > >                 compatible =3D "google,lga-cpm";
> > >                 #clock-cells =3D <1>;
> > >                 ...
> > >                 cpm_pd: power-controller {
> > >                         // does this need its own 'compatible' ?
> > >
> > >                         #power-domain-cells =3D <1>;
> > >                         power-domains =3D <&cpm_pd PD_SSWRP_AOC>, /* =
~21 more entries */ ...;
> > >                         power-domains-child-ids =3D <PD_AOC_CORE>, /*=
 ~21 more entries */ ...;
> > >                 };
> >
> > No, this looks awkward. The node has a cyclic dependency to itself.
>
> Notably, the only current DTS user (commit d6ee7c681427 ("ARM: dts:
> ux500: Add power domains"), in linux-next) also has cyclic
> dependencies...

Oh, I will need to look at that, that's not how it supposed to be done.

>
> > Instead, the "cpm: system-controller" is probably the correct place to
> > specify the parent domain with a #power-domain-cells =3D <1>.
> >
> > Then for the child power domains, a child node in DT should be used.
> > Along the lines of:
> >
> > cpm_pd_child: power-controller {
> >       #power-domain-cells =3D <1>;
> >       power-domains =3D <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...=
;
> >       power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21 more entries */=
 ...;
> > };
>
> Hmm, I'm still not sure how that one will turn out. The hierarchy here
> is up to 4 levels deep, so that's a lot of new artificial
> power-controller nodes. And it means my genpd driver now has to
> dynamically walk its descendants to create a bunch of providers.

I see your concern. The part I am missing to better understand is the
consumer part. Don't we have consumers for any of these child power
domains?

>
> And it again makes it even harder for the clock driver to find the
> correct power controller node. (Or, perhaps I'm doing it all wrong in
> patch 4?)

I will have a look.

>
> All in all, it feels like power-domains-child-ids is most relevant for a
> cross-provider hierarchy, and not necessarily for an intra-provider
> hierarchy.
>
> > >
> > >                 // potentially future additions, where CPM may contro=
l
> > >                 // an external PMIC or other components:
> > >                 pmic {
> > >                         ...
> > >                 };
> > >         };
> > >
> > > Notably, this requires a new node because I do not want 'cpm' to have
> > > its own 'power-domains' property -- doing so would create ambiguity f=
or
> > > the other functions within this multi-device (i.e., it would appear t=
o
> > > be describing domains that should also attach to the clock controller=
,
> > > reset controller, irqchip, ...).
> >
> > Not sure what the problem is with that. We have plenty of cases where
> > a device node represents a provider of multiple types (clks,
> > power-domain, reset, etc).
>
> I was specifically talking about the 'power-domains' property, as placed
> on the same node as the clock controller.
>
> In such a case auxiliary_bus_probe() -> dev_pm_domain_attach() would
> (try to) attach those domains to all of the above devices, which is
> semantically wrong (even though it will fail, as there is likely more
> than 1 domain entry).
>
> But I see you were suggesting inventing new DT nodes for these
> sub-power-controllers. So that concern is not relevant.
>
> > In many of those case, it also make sense to spin of an auxiliary
> > device/driver per provider type from the parent platform driver.
> > Except that it makes sense from high level point of view, it also
> > allows us to put the clock driver in the clock subsystem and the
> > power-domain driver in pmdomain subsystem, for example. You should
> > probably do that here as well, if it makes sense of course.
>
> To be clear, this series already uses auxiliary devices for its genpd
> provider, clock, irqchip, and reset drivers.

That's great!

>
> > > Is this structure what you're looking for?
> > >
> > > If so:
> > >
> > > This adds a little complication to clock handling. CPM clocks have a
> > > dependency on power domains. This is easily expressed today, where
> > > clocks come from the same 'cpm' node and can simply look up their kno=
wn
> > > firmware-ID -> PD-ID mapping directly on the same node. Now, they nee=
d
> > > to find the 'cpm_pd' subnode for this. Doable, but would require
> > > teaching multiple drivers to memorize the 'power-controller' subnode
> > > name or some similar scheme. Is this what you'd like to see?
>
> I don't think you addressed this point. Specifically, see
> cpm_clk_attach_pd() in patch 4. This is much more difficult to do with
> your suggested DT structure.

I will have look and get back to you.

[...]

Kind regards
Uffe

