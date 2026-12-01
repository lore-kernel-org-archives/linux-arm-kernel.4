Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93663606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CxKSredR;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVmfnnOm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+I9c9zLqLG1RWzaX2uoW+dRlYIdSgxzQvhXMSOW9nnw=; b=CxKSredR+PfkTFb8h6fWawFaZu
	+9C+BSElFStbW/iytcj7TrcMaIOUIk6XTl4YTqbYE9FKwbbDYLUgVp9vV7vsQzNaZzUGJAr14djJQ
	oEvOUuvaS4NiuYicyjjgXMC8tgfPb40W/TU10Qk8DgjBrDdBNL4Z2JO7Va0BpFuIeAKPBFoQ/g/Qn
	j5bq9yvjQ2hs5hghSiG8YxoEE9xf8gPqlTJM4Ktr2FLxVGAUy/67qWRCw5pSw5sibkyDM1YXE0gpe
	gDqAV2iM+CXS+RvcCJS5WlzFIdzG3ocvv1JnlDqDuMIxco1ZzIXR7AdzUTn9U1qvhvFtD8W0c/mjz
	Yoew8pRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMiy-00000007j9G-3eON;
	Tue, 01 Dec 2026 12:12:50 +0000
Received: from mail-ej1-x647.google.com ([2a00:1450:4864:20::647])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMiw-00000007j7U-1zrm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:12:43 +0000
Received: by mail-ej1-x647.google.com with SMTP id a640c23a62f3a-c50e035a2d5so1070207366b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127158; x=1796731958; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+I9c9zLqLG1RWzaX2uoW+dRlYIdSgxzQvhXMSOW9nnw=;
        b=nVmfnnOmJYBQiftATBjDdCT0eTaQy432RfXKfe1ARvX1wdX98TAnoUvQ0bjyX/SSlU
         H5evDw8AMListbxVr6W+72BZIGx/pf9DuinD3UwVWuZTKkYNbkufM2FStkaQvW5+6DV2
         vVmwI2d00G7HRCgrpSGZgv7xxEMFNMzqcP3rGuMmy0GwlRevLaZj8hVc/3dvgXqR4UMB
         eLU5PoXVRPJ+0vyV65KKipihNgMyoy4aeUVR2zn8YrbFEsTIkN+XK9R+4HvTiY1bzMrQ
         QBIkA5OT8hUFtwjH0xWhYMl+785rKWUV1/VWK6sCCp/M3X9LHOztyeZkdaC7VhEQ4iv0
         b0Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127158; x=1796731958;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+I9c9zLqLG1RWzaX2uoW+dRlYIdSgxzQvhXMSOW9nnw=;
        b=f8o7QAYcr3rQhLbJb7OCYGUNu8hzIqcfv0aa7n0BNKOyDEyIQicMPOtOofG4hLchDJ
         ICOQqq4BSWMbjJbrG/sXSLhvKagsGjI5NnyXqPHVSHqnN8uH4cUq+KgFR90GNAXjvwI1
         WWLKBbIsYVxLuabz3Y172nYIR1TCzokuADu5r3r6hIreUO1ajxfkldMn/Vmf7d/B7ZRh
         skIkK+GiSInjHRQ0SSVLX/zMI38BrJFyklv5oHxs+uD1iAPKjxLkcFyCPtAWKemeYInU
         AhAjqgPrnIXcRg+5C4BH0ADOYexa3bYVGdJFayPVMIqI0Ec5TH/CdNKy0iDbv296I+L4
         ypQA==
X-Forwarded-Encrypted: i=1; AL+hErFDb6pwTP7fYgTm1sW+R3jPiBKlpFL91Y5tbLB1I+piX0NuWWhdk4aVAVfziFILxnDeV5IfOmLMNFc441h53TbY@lists.infradead.org
X-Gm-Message-State: APuU4Z821o7opj03Jg1PGdpTWGyi8/KHoEVXcm6oFKvwe/IDK1WI2EXk
	rslnU4pWNV9012o2WgffqIR4tZICjwBht7wTkHjx1ETvFf0Khlayxqb2vfvkkBjBfNNf+7R3UtD
	mjg==
X-Received: from edcns3-n2.prod.google.com ([2002:a05:6402:c6c3:20b0:6b8:9a3c:9b74])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:608c:b0:c2e:6a4f:a88b
 with SMTP id a640c23a62f3a-c513a1f5c8cmr2939511566b.0.1796127157970; Tue, 01
 Dec 2026 04:12:37 -0800 (PST)
Date: Tue, 01 Dec 2026 13:11:53 +0100
In-Reply-To: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-perf-prot-mte-v1-0-4dc4e1da7460@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-perf-prot-mte-v1-4-4dc4e1da7460@google.com>
Subject: [PATCH 4/4] perf bench mem: Support PROT_MTE on arm64
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_041242_539004_923D5BD4 
X-CRM114-Status: GOOD (  14.97  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for '--prot mte,...' to benchmark PROT_MTE mappings.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 tools/perf/Documentation/perf-bench.txt |  7 +++++--
 tools/perf/bench/mem-functions.c        | 11 ++++++++++-
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/tools/perf/Documentation/perf-bench.txt b/tools/perf/Documenta=
tion/perf-bench.txt
index 0a3ad2284f19..fd09f3fc206b 100644
--- a/tools/perf/Documentation/perf-bench.txt
+++ b/tools/perf/Documentation/perf-bench.txt
@@ -291,13 +291,16 @@ Create multiple threads to call mmap/munmap concurren=
tly.
=20
 --prot=3D<PROT>::
 Specify memory protection for mapping memory buffers (default:
-read,write). Available values are none, read, write and exec, as a
-comma-separated list.
+read,write). Available values are none, read, write, exec and, on
+arm64, mte (PROT_MTE), as a comma-separated list.
 The benchmark loads from each page of a readable mapping and stores to
 each page of a writable one: 'read' maps the zero page, 'write' takes a
 single write fault per page, and 'read,write' maps the zero page before
 breaking copy-on-write. Mappings that are neither readable nor writable
 are not accessed.
+With mte, the kernel initialises the allocation tags of each page when
+it first maps it, unless the CPU doesn't support MTE, in which case
+mmap() ignores PROT_MTE.
=20
 SUITES FOR 'numa'
 ~~~~~~~~~~~~~~~~~
diff --git a/tools/perf/bench/mem-functions.c b/tools/perf/bench/mem-functi=
ons.c
index 84247f83da59..722aa4189737 100644
--- a/tools/perf/bench/mem-functions.c
+++ b/tools/perf/bench/mem-functions.c
@@ -29,6 +29,11 @@
 #include <linux/log2.h>
 #include <pthread.h>
=20
+/* arm64 only (asm/mman.h), but missing from older C libraries. */
+#if defined(__aarch64__) && !defined(PROT_MTE)
+#define PROT_MTE	0x20
+#endif
+
 #define K 1024
=20
 #define PAGE_SHIFT_4KB		12
@@ -65,7 +70,7 @@ static const struct option bench_common_options[] =3D {
 		    "Use a cycles event instead of gettimeofday() to measure performance=
"),
=20
 	OPT_STRING(0, "prot", &prot_str, "read,write",
-		   "Memory protection: none, read, write, exec (comma-separated)"),
+		   "Memory protection: none, read, write, exec, mte (arm64) (comma-separ=
ated)"),
=20
 	OPT_END()
 };
@@ -285,6 +290,10 @@ static int parse_arg_prot(const char *str)
 			prot |=3D PROT_WRITE;
 		else if (len =3D=3D strlen("exec") && !strncmp(str, "exec", len))
 			prot |=3D PROT_EXEC;
+#ifdef PROT_MTE
+		else if (len =3D=3D strlen("mte") && !strncmp(str, "mte", len))
+			prot |=3D PROT_MTE;
+#endif
 		else
 			return -1;
=20

--=20
2.56.1.839.g22a8290db9-goog


