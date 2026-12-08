Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF452606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R2jbFfi8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=d7g+hbdP;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=pOamHVgK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EP/BO/2X9u7Bg7zLVEUgg2Hzl2yIXV07KLbRQdUQvds=; b=R2jbFfi8OAJ/Ib
	wNC5Sq1181OL7/1Ut0OQRFOI9bl9eWLN8fXaZARdqpzqt8QylGACgUaBxgiP68WQAvzF0d9wkZBbR
	TCYyDSd5GMyE19Ls5fkuizpQ/mGzgI3y4iD/f3RxVm7WL3kPzHxIQSNPtd6+TIh3XqmUYg0Mih8yR
	+B33cSYNlXFW3H3mRGUfz1+8pR219F6kJ9EbZ4oS//Y+oJ5MbKHv7H+6tnTXSJBvlN0SElC1lTB47
	Z4XPuKFV3P0K2DaT2Udm19D4Zc5mDLksJ9SLldtAsGxUlBB/pDJ11k9vp77oM9w+T3WcQtithfoqL
	SEwyo8GKeKDTs+8A8Rqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0vP-0000000A9FX-0Xus;
	Tue, 08 Dec 2026 19:32:31 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0vH-0000000A98I-01zd
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 08 Dec 2026 19:32:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=EP/BO/2X9u7Bg7zLVEUgg2Hzl2yIXV07KLbRQdUQvds=; b=d7g+hbdPmLml9gn+Byoao7RIib
	+NieDQrT5BHdqnz/X34Ly45JuRk8+v5fadd9it1PKl+GDKBwI0G7pa6wf8i/XIcwVnER8eN6uRP5B
	6hp84zfuNJVtQFPiz+Fqcd8+dyuvdqxwhCQBdMPIXAVBbYfz/T7XewHtoUYS91vzCVt9KBN8CBdeM
	Hqi0G4maTtizy7k3H2sEcFFaqcyRexyehatRCHQ7kUKY82Kel+BWWbLgE0OllZHmonMa3Vdk99vZ+
	INaj5Gv0WpSQ24lrsNPJHWpboXuwoi87sbtzgjxmbervroiXZQ7gV5V5itHtc/xT1NKvLMRwjP9p0
	WpVOkLsw==;
Received: from fanzine2.igalia.com ([213.97.179.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0vD-000000007zL-3pE8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:32:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=EP/BO/2X9u7Bg7zLVEUgg2Hzl2yIXV07KLbRQdUQvds=; t=1796758339; x=2112118339; 
	b=pOamHVgKzFn3BwwSTgjJan8bsUwp+Pl8Z+srhgxCIOR9QXGK4LFWw4+LBhGx+k4rndfx4xWNYma
	fIDiN2IVsZbPgkvAaut91wQNd8AMcICuUrYCiL7zqsHFSOkCW31/YsKkf26tbS30K7DgaFZ87dgji
	Uk2N3WPw/C571j4c7k0q5Pd7/mqxNA2hxmGpuyqd3wohvGP+/bUDs42YpdM0xZJWOmbv0EEPlWhVW
	6wxmc3wTftREFV8wlGSdB0erPtWAE3IYKxgstOZT3ZAraVtnu/eWoxhvN88ve8MbwjXUYCjVs3sQQ
	MeiVFFsz3eWMe6DkdOOGWC8vErgvxehN4D/A==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xb0v9-00000003cRA-2VBy;
	Tue, 08 Dec 2026 20:32:15 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Tue, 08 Dec 2026 16:31:36 -0300
Subject: [PATCH v11 12/16] syscalls: Avoid matching substrings in the ABI
 parsing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-tonyk-syscall_table-v11-12-6785839ca190@igalia.com>
References: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
In-Reply-To: <20261208-tonyk-syscall_table-v11-0-6785839ca190@igalia.com>
To: Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmanon <arnd@arndb.de>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, kernel-dev@igalia.com, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 linux-alpha@vger.kernel.org, linux-s390@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
 linux-mips@vger.kernel.org, sparclinux@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Magnus Lindholm <linmag7@gmail.com>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_193219_955045_7126566A 
X-CRM114-Status: GOOD (  11.08  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, the abi parsing for grep will match substrings. For instance, an
ABI called `abc` will match also the ABI called `abcde`. Use the space
limiter to match a complete word and avoid matching substrings.

While here, threat the return of grep command to avoid the script exiting
earlier and being able to do the cleanup.

Acked-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
Change in v11:
- Fix mathing all lines when ABI is not listed
---
 scripts/syscallhdr.sh | 5 ++++-
 scripts/syscalltbl.sh | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/scripts/syscallhdr.sh b/scripts/syscallhdr.sh
index f2d670f45ec8..838acd4e8bb3 100755
--- a/scripts/syscallhdr.sh
+++ b/scripts/syscallhdr.sh
@@ -77,6 +77,9 @@ fi
 infile="$1"
 outfile="$2"
 
+# regex for matching abis in the syscall table
+entry_re="^[0-9A-Fa-fXx]+[[:space:]]+(${abis:-[^[:space:]]+})[[:space:]]+"
+
 guard=_UAPI_ASM_$(basename "$outfile" |
 	sed -e 'y/abcdefghijklmnopqrstuvwxyz/ABCDEFGHIJKLMNOPQRSTUVWXYZ/' \
 	-e 's/[^A-Z0-9_]/_/g' -e 's/__/_/g')
@@ -109,7 +112,7 @@ gen_hdr() {
 	tmpfile=$(mktemp)
 	offset_nr=$2
 
-	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile
+	grep -E "$entry_re" "$input" >"$tmpfile" || [ $? -eq 1 ]
 	while read nr abi name native compat; do
 
 		if [ -n "$offset_nr" ]; then
diff --git a/scripts/syscalltbl.sh b/scripts/syscalltbl.sh
index 1e9cac32c02d..419b9c44f0aa 100755
--- a/scripts/syscalltbl.sh
+++ b/scripts/syscalltbl.sh
@@ -62,6 +62,9 @@ fi
 infile="$1"
 outfile="$2"
 
+# regex for matching abis in the syscall table
+entry_re="^[0-9A-Fa-fXx]+[[:space:]]+(${abis:-[^[:space:]]+})[[:space:]]+"
+
 nxt=0
 
 # gen_tbl(infile, offset_nr)
@@ -70,7 +73,7 @@ gen_tbl() {
 	tmpfile=$(mktemp)
 	offset_nr=$2
 
-	grep -E "^[0-9A-Fa-fXx]+[[:space:]]+$abis" "$input" > $tmpfile
+	grep -E "$entry_re" "$input" >"$tmpfile" || [ $? -eq 1 ]
 	while read nr abi name native compat noreturn; do
 
                 if [ -n "$offset_nr" ]; then

-- 
2.56.1


